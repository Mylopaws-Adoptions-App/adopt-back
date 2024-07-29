from rest_framework import serializers
from .models import IntraCityTravelDriver, VehicleImage
from user.models import Profile
from django.db import transaction


class VehicleImageSerializer(serializers.ModelSerializer):
    class Meta:
        model = VehicleImage
        fields = ['id', 'image']


class IntraCityTravelDriverSerializer(serializers.ModelSerializer):
    aadharCard = serializers.ImageField(max_length=None, use_url=True)
    vehicleRegistration = serializers.ImageField(max_length=None, use_url=True)
    driverLicense = serializers.ImageField(max_length=None, use_url=True)
    vehicle_images = serializers.SerializerMethodField()

    class Meta:
        model = IntraCityTravelDriver
        fields = ['user_id', 'homelat', 'homelon', 'aadharCard', 'vehicleRegistration', 'driverLicense', 'vehicleType', 'vehicleName',
                  'vehicleColor', 'vehicleNumber', 'driverNotifToken', 'vehicle_images', 'isVerified']

    def get_vehicle_images(self, obj):
        vehicle_images = VehicleImage.objects.filter(driver=obj)
        return VehicleImageSerializer(vehicle_images, many=True).data
    @transaction.atomic
    def create(self, validated_data):
        vehicle_images = self.context['request'].FILES.getlist(
            'vehicle_images')
        # name = validated_data.pop('name', None)
        # mobileNumber = validated_data.pop('mobileNumber', None)
        user_id = validated_data['user_id']
        user = Profile.objects.get(id=user_id.id)
        driver = IntraCityTravelDriver.objects.create(
            name=user.name, mobileNumber=user.user.username, **validated_data)

        for image in vehicle_images:
            VehicleImage.objects.create(driver=driver, image=image)

        return driver

    def update(self, instance, validated_data):
        vehicle_images = self.context['request'].FILES.getlist(
            'vehicle_images')
        instance.name = validated_data.get('name', instance.name)
        instance.aadharCard = validated_data.get(
            'aadharCard', instance.aadharCard)
        instance.vehicleRegistration = validated_data.get(
            'vehicleRegistration', instance.vehicleRegistration)
        instance.driverLicense = validated_data.get(
            'driverLicense', instance.driverLicense)
        instance.vehicleType = validated_data.get(
            'vehicleType', instance.vehicleType)
        instance.vehicleName = validated_data.get(
            'vehicleName', instance.vehicleName)
        instance.vehicleColor = validated_data.get(
            'vehicleColor', instance.vehicleColor)
        instance.vehicleNumber = validated_data.get(
            'vehicleNumber', instance.vehicleNumber)
        instance.driverNotifToken = validated_data.get(
            'driverNotifToken', instance.driverNotifToken)
        instance.isVerified = validated_data.get(
            'isVerified', instance.isVerified)
        instance.homelat = validated_data.get(
            'homelat', instance.homelat)
        instance.homelon = validated_data.get(
            'homelon', instance.homelon)
        instance.save()

        for image in vehicle_images:
            VehicleImage.objects.update_or_create(driver=instance, image=image)

        return instance
