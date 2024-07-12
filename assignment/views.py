from vehicleTrack.models import Driver
from pricecalculator.models import Ride, Stop
from rest_framework.response import Response
from rest_framework import status
from django.conf import settings
from django.db import transaction
import requests
from django.utils import timezone
from .models import DriverAvailability
import logging
from django.views.decorators.csrf import csrf_exempt
from rest_framework.decorators import api_view
logger = logging.getLogger(__name__)
from django.db import transaction

def greedy_with_local_search(rides, drivers, date):
    assignments = []
    total_profit = 0
    driver_availabilities = {
        driver: list(DriverAvailability.objects.get(driver=driver, date=date).availability)
        for driver in drivers
    }

    def is_driver_available(driver, start_hour, end_hour):
        return all(driver_availabilities[driver][h % 24] for h in range(start_hour, end_hour + 1))

    def update_driver_availability(driver, start_hour, end_hour):
        for h in range(start_hour, end_hour + 1):
            driver_availabilities[driver][h % 24] = False

    def calculate_profit(ride, driver):
        first_stop = ride.stops.first()
        distance_to_customer = get_distance(driver.vehicle.latitude, driver.vehicle.longitude,
                                            first_stop.latitude, first_stop.longitude)
        total_distance = ride.total_distance + distance_to_customer
        waiting_time = sum(stop.waiting_time for stop in ride.stops.all())
        driver_price = driverCost(total_distance, waiting_time)
        return ride.total_price - driver_price

    # Greedy assignment
    for ride in rides:
        start_hour = (ride.booking_time + timezone.timedelta(hours=5, minutes=30)).hour
        ride_duration = estimate_ride_duration(ride) + sum(stop.waiting_time for stop in ride.stops.all())
        end_hour = (start_hour + ride_duration) % 24

        best_driver = None
        best_profit = float('-inf')

        for driver in drivers:
            if is_driver_available(driver, start_hour, end_hour):
                profit = calculate_profit(ride, driver)
                if profit > best_profit:
                    best_profit = profit
                    best_driver = driver

        if best_driver:
            assignments.append((ride, best_driver))
            total_profit += best_profit
            update_driver_availability(best_driver, start_hour, end_hour)
            logger.info(f"Assigned ride {ride.id} to driver {best_driver.id}. Profit: ${best_profit:.2f}")
        else:
            logger.warning(f"Could not assign ride {ride.id}. No available drivers.")

    logger.info(f"Initial total profit after greedy assignment: ${total_profit:.2f}")

    # Local search
    improved = True
    while improved:
        improved = False
        for i in range(len(assignments)):
            for j in range(i + 1, len(assignments)):
                ride1, driver1 = assignments[i]
                ride2, driver2 = assignments[j]

                # Check if swapping is feasible
                if (is_driver_available(driver2, ride1.booking_time.hour, (ride1.booking_time.hour + estimate_ride_duration(ride1)) % 24) and
                    is_driver_available(driver1, ride2.booking_time.hour, (ride2.booking_time.hour + estimate_ride_duration(ride2)) % 24)):

                    profit_before = calculate_profit(ride1, driver1) + calculate_profit(ride2, driver2)
                    profit_after = calculate_profit(ride1, driver2) + calculate_profit(ride2, driver1)

                    if profit_after > profit_before:
                        # Swap assignments
                        assignments[i], assignments[j] = (ride1, driver2), (ride2, driver1)
                        total_profit += profit_after - profit_before
                        improved = True

                        # Update availabilities
                        update_driver_availability(driver2, ride1.booking_time.hour, (ride1.booking_time.hour + estimate_ride_duration(ride1)) % 24)
                        update_driver_availability(driver1, ride2.booking_time.hour, (ride2.booking_time.hour + estimate_ride_duration(ride2)) % 24)

    return assignments, total_profit

@csrf_exempt
@transaction.atomic
@api_view(['POST'])
def assign_drivers(request):
    try:
        tomorrow = timezone.now().date() + timezone.timedelta(days=1)
        drivers = list(Driver.objects.filter(is_available=True).prefetch_related('vehicle'))
        rides = list(Ride.objects.filter(booking_time__date=tomorrow)
                     .order_by('booking_time')
                     .prefetch_related('stops'))

        logger.info(f"Starting driver assignment for {tomorrow}. {len(rides)} rides to assign.")

        # Initialize driver availability if not already present
        for driver in drivers:
            DriverAvailability.objects.get_or_create(
                driver=driver,
                date=tomorrow,
                defaults={'availability': [True] * 24}
            )

        final_assignments, total_profit = greedy_with_local_search(rides, drivers, tomorrow)

        # Log the results
        logger.info(f"Final assignments: {final_assignments}")
        logger.info(f"Total profit: {total_profit}")

        # Update the Ride objects with assigned drivers and DriverAvailability
        for ride, driver in final_assignments:
            ride.driver = driver
            ride.save()

            # Update DriverAvailability
            start_hour = (ride.booking_time + timezone.timedelta(hours=5, minutes=30)).hour
            ride_duration = estimate_ride_duration(ride) + sum(stop.waiting_time for stop in ride.stops.all())
            end_hour = (start_hour + ride_duration) % 24

            driver_availability = DriverAvailability.objects.get(driver=driver, date=tomorrow)
            availability = driver_availability.availability
            for h in range(start_hour, end_hour + 1):
                availability[h % 24] = False
            driver_availability.availability = availability
            driver_availability.save()

        logger.info("Driver assignments completed and saved.")

        return Response({"message": "Driver assignments completed successfully", "total_profit": total_profit}, status=status.HTTP_200_OK)

    except Exception as e:
        logger.error(f"Error in assign_drivers: {str(e)}")
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)




def estimate_ride_duration(ride):
    api_key = settings.GOOGLE_MAPS_API_KEY
    origin = ride.stops.first()
    origin_lat, origin_lon = origin.latitude, origin.longitude
    destination = ride.stops.last()
    destination_lat, destination_lon = destination.latitude, destination.longitude
    stops = ride.stops.all()
    n = len(stops)
    stops = stops[1:n-1]
    waypoints = []
    total_duration = 0

    for stop in stops:
        waypoints.append(f"{stop.latitude},{stop.longitude}")
    waypoints = '|'.join(waypoints)
    base_url = "https://maps.googleapis.com/maps/api/directions/json?"

    origin = f"{origin_lat},{origin_lon}"
    destination = f"{destination_lat},{destination_lon}"
    waypoints_str = f"&waypoints=optimize:true|{waypoints}" if waypoints else ""

    url = f"{base_url}origin={origin}&destination={destination}{waypoints_str}&mode=driving&key={api_key}"
    response = requests.get(url)
    if response.status_code == 200:
        directions = response.json()

        if directions['status'] == 'OK':
            legs = directions['routes'][0]['legs']
            total_duration += sum(leg['duration']['value'] for leg in legs)

        else:
            return f"Error in response: {directions['status']}"
    else:
        return f"Request failed with status code: {response.status_code}"
    if ride.roundTrip:
        url = f"{base_url}origin={destination}&destination={origin}&mode=driving&key={api_key}"
        response = requests.get(url)
        if response.status_code == 200:
            directions = response.json()

            if directions['status'] == 'OK':
                legs = directions['routes'][0]['legs']
                total_duration += sum(leg['duration']['value'] for leg in legs)

            else:
                return f"Error in response: {directions['status']}"
        else:
            return f"Request failed with status code: {response.status_code}"
    return int(total_duration / 3600)


def get_distance(lat1, lon1, lat2, lon2):
    api_key = settings.GOOGLE_MAPS_API_KEY
    url = f'https://maps.googleapis.com/maps/api/distancematrix/json?units=metric&origins={lat1},{lon1}&destinations={lat2},{lon2}&key={api_key}'
    response = requests.get(url)
    data = response.json()
    distance = data['rows'][0]['elements'][0]['distance']['value'] / 1000
    return distance


def driverCost(total_distance, waiting_time):
    base_fare = 20
    wait_fare = 50
    total_price = total_distance * base_fare + waiting_time * wait_fare
    return total_price

@csrf_exempt
@api_view(['POST'])
def reset_driver_availability(request):
    try:
        # Get the date from the request or default to tomorrow
        date_str = request.data.get('booking_time')
        if date_str:
            reset_date = timezone.datetime.strptime(date_str, '%Y-%m-%d').date()
        else:
            reset_date = timezone.now().date() + timezone.timedelta(days=1)

        drivers = Driver.objects.all()
        for driver in drivers:
            driver.is_available = True
            driver_availability, created = DriverAvailability.objects.get_or_create(
                driver=driver,
                date=reset_date,
                defaults={'availability': [True] * 24}
            )
            if not created:
                driver_availability.availability = [True] * 24
                driver_availability.save()
        
        logger.info(f"Driver availability reset for {reset_date}.")
        return Response({"message": "Driver availability reset successfully."}, status=status.HTTP_200_OK)
    
    except Exception as e:
        logger.error(f"Error resetting driver availability: {str(e)}")
        return Response({"error": f"An unexpected error occurred {e}"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
