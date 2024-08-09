from .models import DriverAvailability
from .utils import get_distance, estimate_ride_duration, driverCost, reset_driver_availability, reset_driver_coords
from django.utils import timezone
import logging
from vehicleTrack.models import Driver
from order.models import Order
from pricecalculator.models import Ride
from rest_framework.response import Response
from rest_framework import status
from django.db import transaction
logger = logging.getLogger(__name__)


def greedy_with_local_search(rides, drivers, date):
    assignments = []
    total_profit = 0
    driver_availabilities = {
        driver: list(DriverAvailability.objects.get(
            driver=driver).availability)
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
        start_hour = (ride.booking_time +
                      timezone.timedelta(hours=5, minutes=30)).hour
        ride_duration = estimate_ride_duration(
            ride) + sum(stop.waiting_time for stop in ride.stops.all())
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
            logger.info(
                f"Assigned ride {ride.id} to driver {best_driver.profile}. Profit: ${best_profit:.2f}")
        else:
            logger.warning(
                f"Could not assign ride {ride.id}. No available drivers.")

    logger.info(
        f"Initial total profit after greedy assignment: ${total_profit:.2f}")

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

                    profit_before = calculate_profit(
                        ride1, driver1) + calculate_profit(ride2, driver2)
                    profit_after = calculate_profit(
                        ride1, driver2) + calculate_profit(ride2, driver1)

                    if profit_after > profit_before:
                        # Swap assignments
                        assignments[i], assignments[j] = (
                            ride1, driver2), (ride2, driver1)
                        total_profit += profit_after - profit_before
                        improved = True

                        # Update availabilities
                        update_driver_availability(driver2, ride1.booking_time.hour, (
                            ride1.booking_time.hour + estimate_ride_duration(ride1)) % 24)
                        update_driver_availability(driver1, ride2.booking_time.hour, (
                            ride2.booking_time.hour + estimate_ride_duration(ride2)) % 24)

    return assignments, total_profit

def update_walker_location(ride, driver):
    """
    Update the driver's current location to the customer's pickup location
    after a ride is completed.
    """
    driver.currlat = ride.pickupLat
    driver.currlon = ride.pickupLon
    driver.save()
@transaction.atomic
def assign_drivers_cron():
    try:
        reset_driver_availability()
        reset_driver_coords()

        tomorrow = timezone.now().date() + timezone.timedelta(days=1)
        drivers = list(Driver.objects.filter(
            is_available=True).prefetch_related('vehicle'))
        rides = list(Ride.objects.filter(booking_time__date=tomorrow)
                     .order_by('booking_time')
                     .prefetch_related('stops'))

        logger.info(
            f"Starting driver assignment for {tomorrow}. {len(rides)} rides to assign.")

        # Initialize driver availability if not already present
        for driver in drivers:
            DriverAvailability.objects.get_or_create(
                driver=driver,
                defaults={'availability': [True] * 24}
            )

        final_assignments, total_profit = greedy_with_local_search(
            rides, drivers, tomorrow)

        # Log the results
        logger.info(f"Final assignments: {final_assignments}")
        logger.info(f"Total profit: {total_profit}")

        # Update the Ride objects with assigned drivers and DriverAvailability
        for ride, driver in final_assignments:
            ride.driver = driver
            ride.save()
            order = Order.objects.get(order_id=ride.order.order_id, seller__username='dummy_seller')
            order.seller = driver.profile.user
            order.save()
            update_walker_location(ride, driver)
            # Update DriverAvailability
            start_hour = (ride.booking_time +
                          timezone.timedelta(hours=5, minutes=30)).hour
            ride_duration = estimate_ride_duration(
                ride) + sum(stop.waiting_time for stop in ride.stops.all())
            end_hour = (start_hour + ride_duration) % 24

            driver_availability = DriverAvailability.objects.get(
                driver=driver)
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

