from .models import Availability, Walker, Walk
from .utils import reset_walker_availability
from order.models import Order
from django.utils import timezone
from django.conf import settings
import requests
import logging
from rest_framework.response import Response
from rest_framework import status
from django.db import transaction
logger = logging.getLogger(__name__)


def least_distance_assignment(walks, walkers):
    assignments = []
    walker_availabilities = {
        walker: list(Availability.objects.get(
            walker=walker).availability)
        for walker in walkers
    }

    def is_walker_available(walker, start_hour, end_hour):
        return all(walker_availabilities[walker][h % 24] for h in range(start_hour, end_hour + 1))

    def update_walker_availability(walker, start_hour, end_hour):
        for h in range(start_hour, end_hour + 1):
            walker_availabilities[walker][h % 24] = False

    def get_distance(lat1, lon1, lat2, lon2):
      api_key = settings.GOOGLE_MAPS_API_KEY
      url = f'https://maps.googleapis.com/maps/api/distancematrix/json?units=metric&origins={lat1},{lon1}&destinations={lat2},{lon2}&key={api_key}'
      response = requests.get(url)
      data = response.json()
      distance = data['rows'][0]['elements'][0]['distance']['value'] / 1000
      return distance
    

    for walk in walks:
        start_hour = (walk.scheduledDate +
                      timezone.timedelta(hours=5, minutes=30)).hour
        walk_duration = walk.duration
        end_hour = (start_hour + walk_duration) % 24

        best_walker = None
        least_distance = float('inf')
        for walker in walkers:
            if is_walker_available(walker, start_hour, end_hour):
              distance = get_distance(walker.currlat, walker.currlon, walk.pickupLat, walk.pickupLon)
              if distance < least_distance:
                  least_distance = distance
                  best_walker = walker
        if best_walker:
            assignments.append((walk, best_walker))
            update_walker_availability(best_walker, start_hour, end_hour)
            logger.info(
                f"Assigned walk {walk.id} to walker {best_walker.profile}.")
        else:
            logger.info(
                f"Could not assign walk {walk.id}. No available walkers.")
    return assignments

def update_walker_location(walk, walker):
    """
    Update the walker's current location to the customer's pickup location
    after a walk is completed.
    """
    walker.currlat = walk.pickupLat
    walker.currlon = walk.pickupLon
    walker.save()

@transaction.atomic
def assign_walkers_cron():
    try:
        reset_walker_availability()

        tomorrow = timezone.now().date() + timezone.timedelta(days=1)
        walkers = list(Walker.objects.filter(
            is_available=True))
        walks = list(Walk.objects.filter(scheduledDate__date=tomorrow)
                     .order_by('scheduledDate'))

        logger.info(
            f"Starting walker assignment for {tomorrow}. {len(walks)} rides to assign.")

        # Initialize driver availability if not already present
        for walker in walkers:
            Availability.objects.get_or_create(
                walker=walker,
                defaults={'availability': [True] * 24}
            )

        final_assignments = least_distance_assignment(
            walks, walkers)

        # Log the results
        logger.info(f"Final assignments: {final_assignments}")

        # Update the Ride objects with assigned drivers and DriverAvailability
        for walk, walker in final_assignments:
            walk.walker = walker
            walk.save()
            order = Order.objects.get(order_id=walk.order.order_id, seller__username='dummy_seller')
            order.seller = walker.profile.user
            order.save()
            update_walker_location(walk, walker)
            # Update DriverAvailability
            start_hour = (walk.scheduledDate +
                          timezone.timedelta(hours=5, minutes=30)).hour
            walk_duration = walk.duration
            end_hour = (start_hour + walk_duration) % 24

            walker_availability = Availability.objects.get(
                walker=walker)
            availability = walker_availability.availability
            for h in range(start_hour, end_hour + 1):
                availability[h % 24] = False
            walker_availability.availability = availability
            walker_availability.save()

        logger.info("Walker assignments completed and saved.")

        return Response({"message": "Walker assignments completed successfully"}, status=status.HTTP_200_OK)

    except Exception as e:
        print(e)
        logger.error(f"Error in assign_drivers: {str(e)}")
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

