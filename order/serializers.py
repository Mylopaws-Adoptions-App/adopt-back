from rest_framework import serializers
from .models import OrderItem, Order, OrderAddress
from marketplace.models import Product
from marketplace.serializers import ProductsSerializer
from dj_rest_auth.models import TokenModel
from django.core.exceptions import ObjectDoesNotExist


class OrderItemSerializer(serializers.ModelSerializer):
    user = serializers.ReadOnlyField(source='user.username')
    product = ProductsSerializer(read_only=True)
    product_id = serializers.IntegerField(write_only=True)

    # amount = serializers.SerializerMethodField("get_amount")

    # def get_amount(self, obj):
    #     total = 0
    #     try:
    #         total = obj.product.price * obj.quantity
    #     except Exception as e:
    #         print (e)
    #         pass
    #     return total

    def create(self, validated_data):

        try:
            produtObj = Product.objects.get(pk=int(validated_data['product_id']), is_deleted=False, brand__is_deleted=False)
        except ObjectDoesNotExist as e:
            raise serializers.ValidationError('Imaginary product not allowed!')

        # if validated_data['quantity'] is not None and produtObj.quantity < validated_data['quantity']:
        #     raise serializers.ValidationError({"quantity": 'Product is out of stock.'})

        try:
            itemObj = OrderItem.objects.filter(product_id=validated_data['product_id'],
                                               user_id=self.context.get("request").user.id,
                                               order__isnull=True)
            if itemObj.count() > 0:
                raise serializers.ValidationError({"item_id": 'Item is already in your cart.'})
        except ObjectDoesNotExist as e:
            pass

        validated_data['order_amount'] = validated_data['quantity'] * produtObj.price
        validated_data['product_price'] = produtObj.price
        validated_data['seller'] = produtObj.seller
        return OrderItem.objects.create(user=validated_data.pop("user"), **validated_data)

    def update(self, item, validated_data):
        try:
            produtObj = Product.objects.get(pk=int(validated_data['product_id']))
        except ObjectDoesNotExist as e:
            raise serializers.ValidationError('Imaginary product not allowed!')

        # if validated_data['quantity'] is not None and produtObj.quantity < validated_data['quantity']:
        #     raise serializers.ValidationError({"quantity": 'Product is out of stock.'})

        if item.product_id != int(validated_data['product_id']):
            raise serializers.ValidationError('Product and item are Imaginary!')

        item.quantity = validated_data.get('quantity', item.quantity)
        item.order_amount = item.quantity * produtObj.price
        item.product_price = produtObj.price
        item.save()
        return item

    class Meta:
        model = OrderItem
        # fields = ['id', 'user', 'quantity', 'product_details']
        fields = '__all__'


class OrderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Order
        fields = '__all__'


class OrderAddressSerilaizer(serializers.ModelSerializer):
    class Meta:
        model = OrderAddress
        fields = '__all__'


class OrderListSerializer(serializers.ModelSerializer):
    order_details = OrderItemSerializer(many=True)
    shipping_address = serializers.SerializerMethodField('getOrderAddressDetails')

    class Meta:
        model = Order
        fields = '__all__'

    def getOrderAddressDetails(self, instance):

        order_address = ''
        try:
            order_address_obj = OrderAddress.objects.get(order=instance, user=instance.user)
            order_address = OrderAddressSerilaizer(order_address_obj).data
        except Exception as e:
            print(e)
            pass

        return order_address

    def create(self, validated_data):
        print("i am here")
        validated_data.update(self.context)
        # updating validated data dictionary with context dictionary
        return super().create(validated_data)
