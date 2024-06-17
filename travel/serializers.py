from rest_framework import serializers
from .models import IntraCityTravelDriver, VehicleImage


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
        fields = '__all__'

    def get_vehicle_images(self, obj):
        vehicle_images = VehicleImage.objects.filter(driver=obj)
        return VehicleImageSerializer(vehicle_images, many=True).data

    def create(self, validated_data):
        vehicle_images = self.context['request'].FILES.getlist(
            'vehicle_images')
        driver = IntraCityTravelDriver.objects.create(**validated_data)

        for image in vehicle_images:
            VehicleImage.objects.create(driver=driver, image=image)

        return driver

    def update(self, instance, validated_data):
        vehicle_images = self.context['request'].FILES.getlist('vehicle_images')
        instance.name = validated_data.get('name', instance.name)
        instance.aadharCard = validated_data.get('aadharCard', instance.aadharCard)
        instance.vehicleRegistration = validated_data.get('vehicleRegistration', instance.vehicleRegistration)
        instance.driverLicense = validated_data.get('driverLicense', instance.driverLicense)
        instance.vehicleType = validated_data.get('vehicleType', instance.vehicleType)
        instance.vehicleName = validated_data.get('vehicleName', instance.vehicleName)
        instance.vehicleColor = validated_data.get('vehicleColor', instance.vehicleColor)
        instance.vehicleNumber = validated_data.get('vehicleNumber', instance.vehicleNumber)
        instance.driverNotifToken = validated_data.get('driverNotifToken', instance.driverNotifToken)
        instance.isVerified = validated_data.get('isVerified', instance.isVerified)
        instance.save()

        for image in vehicle_images:
            VehicleImage.objects.update_or_create(driver=instance, image=image)

        return instance
