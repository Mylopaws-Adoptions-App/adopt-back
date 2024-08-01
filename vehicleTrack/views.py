from rest_framework import viewsets
from .models import Vehicle, Driver
from .serializers import VehicleSerializer, DriverSerializer
from travel.models import IntraCityTravelDriver
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework import status
from user.models import Profile
from rest_framework.authtoken.models import Token

class VehicleViewSet(viewsets.ModelViewSet):
    queryset = Vehicle.objects.all()
    serializer_class = VehicleSerializer

    @action(detail=True, methods=['post'])
    def is_verified(self, request, pk=None):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        if not api_key:
            return Response({"error": "Authorization token is required"}, status=status.HTTP_401_UNAUTHORIZED)
        token = Token.objects.filter(key=api_key).first()

        if not token.user.is_superuser:
            return Response({"error": "Authorization failed"}, status=status.HTTP_401_UNAUTHORIZED)
        try:
            intraCityDriver = IntraCityTravelDriver.objects.get(user_id=pk)
        except IntraCityTravelDriver.DoesNotExist:
            return Response({"error": "Driver not found"}, status=status.HTTP_404_NOT_FOUND)
        if intraCityDriver.isVerified:
            return Response({"message": "Driver is already verified"}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            profile = Profile.objects.get(id=pk)
        except Profile.DoesNotExist:
            return Response({"error": "Profile not found for this mobile number"}, status=status.HTTP_404_NOT_FOUND)
        vehicle_data = {
            "name": intraCityDriver.vehicleName,
            "latitude": intraCityDriver.homelat,
            "longitude": intraCityDriver.homelon,
            "carType": intraCityDriver.vehicleType,
        }
        
        vehicle_serializer = self.get_serializer(data=vehicle_data)
        if vehicle_serializer.is_valid():
            vehicle = vehicle_serializer.save()

            driver_data = {
                "name": intraCityDriver.name,
                "vehicle": vehicle.id,
                "is_available": True,
                "profile": profile.id 
            }
            driver_serializer = DriverSerializer(data=driver_data)
            if driver_serializer.is_valid():
                driver = driver_serializer.save()
                
                # Optionally, update the IntraCityTravelDriver instance
                intraCityDriver.isVerified = True
                intraCityDriver.save()
                
                return Response({
                    "message": "Vehicle created, driver added, and intra-city driver verified successfully",
                    "vehicle": vehicle_serializer.data,
                    "driver": driver_serializer.data
                }, status=status.HTTP_201_CREATED)
            else:
                # If driver creation fails, delete the vehicle and return error
                vehicle.delete()
                return Response(driver_serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        
        return Response(vehicle_serializer.errors, status=status.HTTP_400_BAD_REQUEST)

class DriverViewSet(viewsets.ModelViewSet):
    queryset = Driver.objects.all()
    serializer_class = DriverSerializer