from rest_framework import serializers
from vehicleTrack.models import Driver
from user.models import Profile
from .models import Ride, Stop

class ProfileSerializer(serializers.ModelSerializer):
    class Meta:
        model = Profile
        fields = ['id', 'user', 'name', 'email', 'age', 'job', 'created_at', 'bio']

class DriverSerializer(serializers.ModelSerializer):
    class Meta:
        model = Driver
        fields = ['id', 'name', 'vehicle']

class StopSerializer(serializers.ModelSerializer):
    class Meta:
        model = Stop
        fields = ['id', 'address', 'latitude', 'longitude', 'waiting_time']

class RideSerializer(serializers.ModelSerializer):
    stops = StopSerializer(many=True)
    customer_id = serializers.PrimaryKeyRelatedField(queryset=Profile.objects.all(), source='customer')
    # driver_id = serializers.PrimaryKeyRelatedField(queryset=Driver.objects.all(), source='driver')

    class Meta:
        model = Ride
        fields = ['id', 'customer_id', 'stops', 'total_distance', 'total_price', 'booking_time', 'carType', 'roundTrip']

    def create(self, validated_data):
        
        stops_data = validated_data.pop('stops')
        customer = validated_data.pop('customer')
        ride = Ride.objects.create(customer=customer, **validated_data)
        for stop_data in stops_data:
            stop = Stop.objects.create(**stop_data)
            ride.stops.add(stop)
        return ride

    def update(self, instance, validated_data):
        stops_data = validated_data.pop('stops')
        instance.customer = validated_data.get('customer', instance.customer)
        instance.total_distance = validated_data.get('total_distance', instance.total_distance)
        instance.total_price = validated_data.get('total_price', instance.total_price)
        instance.booking_time = validated_data.get('booking_time', instance.booking_time)
        instance.carType = validated_data.get('carType', instance.carType)
        instance.roundTrip = validated_data.get('roundTrip', instance.roundTrip)
        instance.save()

        # Clear existing stops
        instance.stops.clear()

        # Add new stops
        for stop_data in stops_data:
            stop = Stop.objects.create(**stop_data)
            instance.stops.add(stop)

        return instance
