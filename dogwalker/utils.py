from django.db import transaction
from .models import Walker, Availability, DogWalkerRegistration
import logging
logger = logging.getLogger(__name__)
@transaction.atomic
def reset_walker_availability():
    try:
        walkers = Walker.objects.all()
        for walker in walkers:
            walker.is_available = True
            walker.save()
            walker_availability, created = Availability.objects.get_or_create(
                walker=walker,
                defaults={'availability': [True] * 24, 'default_availability': [True] * 24}
            )
            if not created:
                walker_availability.availability = walker_availability.default_availability
                walker_availability.save()

        logger.info("Driver availability reset successfully.")


    except Exception as e:
        logger.error(f"Error resetting driver availability: {str(e)}")


def reset_walker_coords():
    try:
        walkers = Walker.objects.all()
        for walker in walkers:
            user = DogWalkerRegistration.objects.get(user=walker.profile.id)

            if user.homelat:
                walker.currlat = user.homelat
            if user.homelon:
                walker.currlon = user.homelon
            walker.save()

        logger.info("Walker coordinates reset successfully.")
    except Exception as e:
        logger.error(f"Error resetting walker coordinates: {str(e)}")