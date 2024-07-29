import requests
from django.conf import settings
from django.db import transaction
from .models import DriverAvailability
from travel.models import IntraCityTravelDriver
from vehicleTrack.models import Driver
import logging
logger = logging.getLogger(__name__)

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


@transaction.atomic
def reset_driver_availability():
    try:
        drivers = Driver.objects.all()
        for driver in drivers:
            driver.is_available = True
            driver.save()
            driver_availability, created = DriverAvailability.objects.get_or_create(
                driver=driver,
                defaults={'availability': [True] * 24, 'default_availability': [True] * 24}
            )
            if not created:
                driver_availability.availability = driver_availability.default_availability
                driver_availability.save()

        logger.info("Driver availability reset successfully.")


    except Exception as e:
        logger.error(f"Error resetting driver availability: {str(e)}")


def reset_driver_coords():
    try:
        drivers = Driver.objects.all()
        for driver in drivers:
            user = IntraCityTravelDriver.objects.get(user_id=driver.profile.id)
            vehicle = driver.vehicle
            if user.homelat:
                vehicle.latitude = user.homelat
            if user.homelon:
                vehicle.longitude = user.homelon
            vehicle.save()

        logger.info("Driver coordinates reset successfully.")
    except Exception as e:
        logger.error(f"Error resetting driver coordinates: {str(e)}")
        
