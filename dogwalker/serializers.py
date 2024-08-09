from rest_framework import serializers
from .models import DogWalkerRegistration, Walk, Walker
from user.models import Profile
from order.models import Order
from django.db import transaction


class DogWalkerRegistrationSerializer(serializers.ModelSerializer):
    aadharCard = serializers.FileField(max_length=None, use_url=True)

    class Meta:
        model = DogWalkerRegistration
        fields = ['user', 'pincode', 'address', 'aadharCard', 'homelat', 'homelon',
                  'walkerNotifToken', 'isVerified', 'created_at', 'updated_at']

    @transaction.atomic
    def create(self, validated_data):
        user = validated_data['user']
        user = Profile.objects.get(id=user.id)
        walker = DogWalkerRegistration.objects.create(
            name=user.name, mobileNumber=user.user.username, **validated_data)
        return walker

    def update(self, instance, validated_data):
        instance.name = validated_data.get('name', instance.name)
        instance.aadharCard = validated_data.get(
            'aadharCard', instance.aadharCard)
        instance.walkerNotifToken = validated_data.get(
            'walkerNotifToken', instance.walkerNotifToken)
        instance.isVerified = validated_data.get(
            'isVerified', instance.isVerified)
        instance.pincode = validated_data.get(
            'pincode', instance.pincode)
        instance.address = validated_data.get(
            'address', instance.address)
        instance.save()

        return instance


class WalkerSerializer(serializers.ModelSerializer):
    class Meta:
        model = Walker
        fields = ['name', 'profile', 'is_available', 'created_at', 'currlat', 'currlon']
        read_only_fields = ['created_at']

    def create(self, validated_data):
        return Walker.objects.create(**validated_data)

    def update(self, instance, validated_data):
        instance.name = validated_data.get('name', instance.name)
        instance.is_available = validated_data.get(
            'is_available', instance.is_available)
        instance.save()
        return instance


class WalkSerializer(serializers.ModelSerializer):
    customer_id = serializers.PrimaryKeyRelatedField(
        queryset=Profile.objects.all(), source='customer')
    order_id = serializers.PrimaryKeyRelatedField(
        queryset=Order.objects.all(), source='order', required=False, allow_null=True)

    class Meta:
        model = Walk
        fields = ['id', 'customer_id', 'total_price', 'pickupAddress', 'pickupLat', 'pickupLon', 'duration',
                  'order_id', 'scheduledDate', 'pendingPayment', 'paymentStatus', 'walkStatus']

    def create(self, validated_data):
        customer = validated_data.pop('customer')
        walker = Walk.objects.create(
            customer=customer, **validated_data)
        return walker

    def update(self, instance, validated_data):
        instance.customer = validated_data.get('customer', instance.customer)
        instance.total_price = validated_data.get(
            'total_price', instance.total_price)
        instance.order = validated_data.get('order', instance.order)
        instance.pendingPayment = validated_data.get(
            'pendingPayment', instance.pendingPayment)
        instance.paymentStatus = validated_data.get(
            'paymentStatus', instance.paymentStatus)
        instance.scheduledDate = validated_data.get(
            'scheduledDate', instance.scheduledDate)
        instance.walkStatus = validated_data.get(
            'walkStatus', instance.walkStatus)
        instance.pickupAddress = validated_data.get(
            'pickupAddress', instance.pickupAddress)
        instance.pickupLat = validated_data.get(
            'pickupLat', instance.pickupLat)
        instance.pickupLon = validated_data.get(
            'pickupLon', instance.pickupLon
        )
        instance.save()

        return instance
