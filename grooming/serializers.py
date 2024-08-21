from .models import GroomingRegistration, Groomer, GroomingOrder, GroomingProducts
from rest_framework import serializers
from user.models import Profile
from order.models import Order
from django.db import transaction


class GroomingRegistrationSerializer(serializers.ModelSerializer):
    aadharCard = serializers.FileField(max_length=None, use_url=True)

    class Meta:
        model = GroomingRegistration
        fields = ['user', 'pincode', 'address', 'aadharCard', 'homelat', 'homelon',
                  'groomerNotifToken', 'isVerified', 'created_at', 'updated_at']

    @transaction.atomic
    def create(self, validated_data):
        user = validated_data['user']
        user = Profile.objects.get(id=user.id)
        walker = GroomingRegistration.objects.create(
            name=user.name, mobileNumber=user.user.username, **validated_data)
        return walker

    def update(self, instance, validated_data):
        instance.name = validated_data.get('name', instance.name)
        instance.aadharCard = validated_data.get(
            'aadharCard', instance.aadharCard)
        instance.groomerNotifToken = validated_data.get(
            'groomerNotifToken', instance.groomerNotifToken)
        instance.isVerified = validated_data.get(
            'isVerified', instance.isVerified)
        instance.pincode = validated_data.get(
            'pincode', instance.pincode)
        instance.address = validated_data.get(
            'address', instance.address)
        instance.save()

        return instance


class GroomerSerializer(serializers.ModelSerializer):
    class Meta:
        model = Groomer
        fields = ['name', 'profile', 'is_available', 'created_at']
        read_only_fields = ['created_at']
    
    def create(self, validated_data):
        return Groomer.objects.create(**validated_data)

    def update(self, instance, validated_data):
        instance.name = validated_data.get('name', instance.name)
        instance.is_available = validated_data.get(
            'is_available', instance.is_available)
        instance.save()
        return instance

class GroomingProductSerializer(serializers.ModelSerializer):
    class Meta:
        model = GroomingProducts
        fields = ['id', 'name', 'price', 'description', 'dogSize', 'created_at']
        read_only_fields = ['created_at']


class GroomingOrderSerializer(serializers.ModelSerializer):
    customer_id = serializers.PrimaryKeyRelatedField(
        queryset=Profile.objects.all(), source='customer')
    order_id = serializers.PrimaryKeyRelatedField(
        queryset=Order.objects.all(), source='order', required=False, allow_null=True)
    product_id = serializers.PrimaryKeyRelatedField(
        queryset=GroomingProducts.objects.all(), source='product', required=False, allow_null=True)
    groomer_id = serializers.PrimaryKeyRelatedField(
        queryset=Groomer.objects.all(), source='groomer', required=False, allow_null=True)
    
    class Meta:
        model = GroomingOrder
        fields = ['id', 'customer_id', 'order_id', 'product_id', 'groomer_id', 'address', 
                  'homeService', 'total_price', 'scheduledDate', 'pendingPayment', 
                  'paymentStatus', 'created_at']
        read_only_fields = ['created_at']
    
    def create(self, validated_data):
        customer = validated_data.pop('customer')
        order = validated_data.pop('order', None)
        product = validated_data.pop('product', None)
        
        grooming_order = GroomingOrder.objects.create(
            customer=customer, 
            order=order,
            product=product,
            **validated_data
        )
        return grooming_order

