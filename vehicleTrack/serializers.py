from rest_framework import serializers
from .models import Vehicle, Driver
class VehicleSerializer(serializers.ModelSerializer):
    class Meta:
        model = Vehicle
        fields = ['id', 'name', 'latitude', 'longitude', 'updated_at', 'carType']

class DriverSerializer(serializers.ModelSerializer):
    class Meta:
        model = Driver
        fields = ['name', 'vehicle', 'is_available', 'profile']
