from .utils import reset_driver_availability
from .cron import assign_drivers_cron
from rest_framework.response import Response
from rest_framework import status
from django.db import transaction
from .models import DriverAvailability
import logging
from django.views.decorators.csrf import csrf_exempt
from django.db import transaction
from rest_framework.decorators import api_view
from travel.models import IntraCityTravelDriver
from rest_framework.authtoken.models import Token
from vehicleTrack.models import Driver
logger = logging.getLogger(__name__)


@csrf_exempt
@api_view(['POST'])
@transaction.atomic
def assign_drivers(request):
    user = request.user
    if not user.is_superuser:
        return Response({"error": "Only superusers can access this endpoint"}, status=status.HTTP_403_FORBIDDEN)
    try:
        assign_drivers_cron()
        return Response({"message": "Driver assignments completed successfully"}, status=status.HTTP_200_OK)
    except Exception as e:
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


@csrf_exempt
@api_view(['POST'])
def reset_availability(request):
    try:
        reset_driver_availability()
        return Response({"message": "Driver availability reset successfully."}, status=status.HTTP_200_OK)
    except Exception as e:
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


@csrf_exempt
@transaction.atomic
@api_view(['POST'])
def update_driver_availability(request):
    try:
        driver_id = request.user.profile.id
        availability = request.data.get('availability')
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        token = Token.objects.filter(key=api_key).first()
        if token.key != api_key:
            return Response({"error": "Invalid API key"}, status=status.HTTP_401_UNAUTHORIZED)
        if not all([driver_id, availability]):
            return Response({"error": "Missing required parameters"}, status=status.HTTP_400_BAD_REQUEST)
        driver_availability, created = DriverAvailability.objects.get_or_create(
            driver_id=driver_id,
            defaults={'availability': availability,
                      'default_availability': availability
                      }
        )
        if not created:
            driver_availability.availability = availability
            driver_availability.default_availability = availability
            driver_availability.save()

        return Response({'message': 'Driver availability updated successfully'},
                        status=status.HTTP_200_OK)
    except Exception as e:
        return Response({'error': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


@csrf_exempt
@api_view(['GET'])
def get_driver_availability(request):
    user = request.user
    if not user.is_staff:
        return Response({"error": "Unauthorized"}, status=status.HTTP_401_UNAUTHORIZED)
    availability = DriverAvailability.objects.get(driver_id=user.profile.id)
    return Response({'availability': availability.default_availability}, status=status.HTTP_200_OK)


@csrf_exempt
@transaction.atomic
@api_view(['POST'])
def reset_driver_coords(request):
    try:
        reset_driver_coords()
        return Response(data={
            'message': "Driver coordinates reset successfully"}, status=status.HTTP_200_OK)
    except Exception as e:
        logger.error(f"Error resetting driver coordinates: {str(e)}")
        return Response(data={
            'error': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
