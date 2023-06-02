from rest_framework import serializers
from .models import *

class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = '__all__' # ['id', 'name', 'description', 'is_service']

class ProductImagesSerializer(serializers.ModelSerializer):
    class Meta:
        model = ProductImages
        fields = '__all__'

class ProductsSerializer(serializers.ModelSerializer):
    product_images = serializers.StringRelatedField(many=True)
    category_name = serializers.CharField(read_only=True, source="category.name")
    brand_name = serializers.CharField(read_only=True, source="brand.name")
    weight_unit_name = serializers.CharField(read_only=True, source="weight_unit.name")
    product_type = serializers.SerializerMethodField(method_name='conversion_bool')
    def conversion_bool(self, instance):
        if instance.product_type == True:
            return "VEG"
        else:
            return "NON VEG"

    class Meta:
        model = Product
        fields = '__all__'

# class TagSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Tag
#         fields = ['name']
#
#
# class ConsumableSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Consumable
#         fields = ['name', 'description', 'price', 'quantity', 'static_id']
#
#
# class ConsumableDetailSerializer(ConsumableSerializer):
#     category = CategorySerializer()
#     tags = TagSerializer(many=True)
#
#
#     class Meta:
#         fields = ConsumableSerializer.Meta.fields + ['category', 'tags']
#
#
#
# class ServiceSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Service
#         fields = ['name', 'description', 'price', 'quantity', 'static_id', "doctor_name", "doctor_specialty"]
#
#
# class ServiceDetailSerializer(ServiceSerializer):
#     category = CategorySerializer()
#     tags = TagSerializer(many=True)
#
#     class Meta:
#         fields = ServiceSerializer.Meta.fields + ['category', "tags"]
#
#
# class OrderListSerializer(serializers.ModelSerializer):
#
#
#     class Meta:
#         model = Order
#         fields = ['id', 'user', 'item', 'quantity', 'status', 'created_at', 'updated_at']