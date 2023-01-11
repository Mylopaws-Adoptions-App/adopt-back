from rest_framework import serializers
from .models import *

class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = ['id', 'name', 'description', 'is_service']


class TagSerializer(serializers.ModelSerializer):
    class Meta:
        model = Tag
        fields = ['name']


class ConsumableSerializer(serializers.ModelSerializer):
    class Meta:
        model = Consumable
        fields = ['name', 'description', 'price', 'quantity', 'static_id']


class ConsumableDetailSerializer(ConsumableSerializer):
    category = CategorySerializer()
    tags = TagSerializer(many=True)


    class Meta:
        fields = ConsumableSerializer.Meta.fields + ['category', 'tags']



class ServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = Service
        fields = ['name', 'description', 'price', 'quantity', 'static_id', "doctor_name", "doctor_specialty"]


class ServiceDetailSerializer(ServiceSerializer):
    category = CategorySerializer()
    tags = TagSerializer(many=True)

    class Meta:
        fields = ServiceSerializer.Meta.fields + ['category', "tags"]


class OrderListSerializer(serializers.ModelSerializer):


    class Meta:
        model = Order
        fields = ['id', 'user', 'item', 'quantity', 'status', 'created_at', 'updated_at']