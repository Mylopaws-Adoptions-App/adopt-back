from django.shortcuts import render
from rest_framework import generics, status
from .models import *
from coupons.models import *
from .serializers import OrderItemSerializer, OrderSerializer, OrderAddressSerilaizer, OrderListSerializer
from user.serializers import AddressSerializer
from rest_framework.exceptions import ValidationError
# from django.core.validators import validate_integer
from rest_framework.response import Response
from collections import OrderedDict
from django.db.models import Sum, Count
# from coupons.helpers import CampaignHelper, CouponHelper
from rest_framework.views import APIView
import datetime
import uuid


# import subprocess
# import sys

# subprocess.check_call([sys.executable, '-m', 'pip', 'install', 'paytmchecksum'])

# Create your views here.
class ListCreateItemsAPIView(generics.CreateAPIView):
    # class ListCreateItemsAPIView(generics.ListCreateAPIView):
    serializer_class = OrderItemSerializer
    queryset = OrderItem.objects.all()

    # def list(self, request, *args, **kwargs):
    #     queryset = OrderItem.objects.filter(user=self.request.user, order__isnull=True)
    #     data={}
    #     data['total_amount'] = queryset.aggregate(Sum('order_amount'))['order_amount__sum']
    #     page = self.paginate_queryset(queryset)
    #     if page is not None:
    #         serializer = self.get_serializer(page, many=True)
    #         data['results'] = serializer.data
    #         return self.get_paginated_response(data)
    #
    #     serializer = self.get_serializer(queryset, many=True)
    #     data['total_amount'] = 'summary'
    #     data['results'] = serializer.data
    #     return Response(data)

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class RetrieveUpdateDestroyItemsAPIView(generics.RetrieveUpdateDestroyAPIView):
    serializer_class = OrderItemSerializer
    queryset = OrderItem.objects.all()


class OrderListDetailsAPIView(generics.ListAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model

    def get_queryset(self):
        queryset = self.model.objects.filter(user=self.request.user, payment_status='Verified')
        search = self.request.query_params.get('order')
        if search is not None:
            queryset = queryset.filter(orderId__icontains=orderId)

        return queryset.order_by('-ordered_date')


class OrderDetailsAPIView(generics.RetrieveAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model
    lookup_field = 'order_id'
    queryset = model.objects.all()

    def get_queryset(self):
        print(self.request.GET)
        queryset = self.model.objects.filter(user=self.request.user, payment_status='Verified')
        return queryset.order_by('-ordered_date')


class OrderCancelAPIView(generics.UpdateAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model
    queryset = model.objects.all()
    lookup_field = 'order_id'

    def update(self, request, *args, **kwargs):
        instance = self.get_object()
        # data = request.data.copy()
        # print(instance, data)
        data = {}
        data['order_status'] = 'cancelled'
        serializer = self.get_serializer(instance, data=data, partial=True)

        if serializer.is_valid():
            serializer.save()
            return Response({"success": "Order has cancelled successfully"}, status=status.HTTP_200_OK)
        else:
            return Response({"message": "failed", "details": serializer.errors})


class OrderCheckOutAPIView(generics.CreateAPIView):
    serializer_class = OrderSerializer

    # queryset = OrderItem.objects.all()
    # def perform_create(self, serializer):
    #     serializer.save(user=self.request.user)

    def create(self, request, *args, **kwargs):
        post_mutable = self.request.data.copy()
        response = {}
        if 'shipping_address' in post_mutable and post_mutable['shipping_address'] != "":
            try:
                shipping_address = Address.objects.get(user=self.request.user, id=post_mutable['shipping_address'])
                shipping_address_serializer = AddressSerializer(shipping_address).data
                shipping_address_serializer.pop('id')
                shipping_address_serializer.pop('user')
            except Exception as e:
                print(e)
                return Response({"error": "Shipping Address has imaginary."}, status=status.HTTP_400_BAD_REQUEST)
        else:
            return Response({"error": "Shipping Address is required."}, status=status.HTTP_400_BAD_REQUEST)

        try:
            orderitem = OrderItem.objects.filter(user=self.request.user, order__isnull=True)
            # for i in orderitem:
            #     print(i.product.quantity)
            #     print(i.quantity)
            #     product_obj = Product.objects.filter(id=i.product.id).update()

            if orderitem.count() > 0:
                response['mrp_total'] = orderitem.aggregate(Sum('order_amount'))['order_amount__sum']
            else:
                return Response({"error": "Your cart is empty."}, status=status.HTTP_400_BAD_REQUEST)
        except Exception as e:
            print(e)
            return Response({"error": "Your cart is empty."}, status=status.HTTP_400_BAD_REQUEST)

        if 'coupon_code' in post_mutable and post_mutable['coupon_code'] != "":
            try:
                coupons_obj = Coupon.objects.get(user=self.request.user, code=post_mutable['coupon_code'],
                                                 redeemed_status=False)
                post_mutable['coupon'] = coupons_obj.id
                response['discount_coupon_amount'] = round(
                    ((response['mrp_total'] * coupons_obj.discount_value) / 100), 2)
            except Exception as e:
                print(e)
                return Response({"error": "Coupon code is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

        try:
            delivery_cost_obj = DeliveryCost.objects.get(pk=1)
            delivery_cost = post_mutable['delivery_cost'] = delivery_cost_obj.delivery_cost
        except Exception as e:
            print(e)

        try:
            response['patym_order_uid'] = post_mutable["patym_order_uid"] = uuid.uuid4().hex
            order_seperated = orderitem.values("seller_id").annotate(Sum("order_amount"))
            print(order_seperated.query)
            response['delivery_cost'] = 0
            for c, i in enumerate(order_seperated, start=1):
                post_mutable['mrp_total'] = i['order_amount__sum']
                post_mutable['discount_coupon_amount'] = round(
                    ((post_mutable['mrp_total'] * coupons_obj.discount_value) / 100), 2)
                post_mutable['payable_amount'] = post_mutable['mrp_total'] - post_mutable['discount_coupon_amount'] + \
                                                 delivery_cost

                post_mutable['user'] = self.request.user.id
                post_mutable['order_id'] = datetime.datetime.now().strftime("%s") + str(c)
                response['delivery_cost'] = response['delivery_cost'] + delivery_cost
                serializer = OrderSerializer(data=post_mutable)
                print(post_mutable)
                if serializer.is_valid():
                    serializer.save()

                    # Save shipping address
                    shipping_address_serializer['order_id'] = serializer.data['id']
                    shipping_address_serializer['user'] = self.request.user
                    OrderAddress.objects.create(**shipping_address_serializer)

                    # quantity subtract from product table
                    # for i in orderitem:
                    #     quantity = i.product.quantity - i.quantity
                    #     Product.objects.filter(id=i.product.id).update(quantity=quantity)
                    try:
                        order_item_update = OrderItem.objects.filter(user=self.request.user, order__isnull=True,
                                                                     seller_id=i['seller_id'])
                        order_item_update.update(order=serializer.data['id'])
                    except Exception as e:
                        print(e)
                    # return Response(serializer.data, status=status.HTTP_201_CREATED)
                else:
                    print(serializer.errors)
                    # return Response(serializer.errors, status=status.HTTP_403_FORBIDDEN)

            order = Order.objects.filter(patym_order_uid=response['patym_order_uid'])
            response['payable_amount'] = order.aggregate(Sum('payable_amount'))['payable_amount__sum']

            serializer = OrderListSerializer(order, many=True)
            response['order'] = serializer.data
            return Response(response, status=status.HTTP_201_CREATED)
        except Exception as e:
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

    # def post(self, request, *args, **kwargs):
    #     requestData = self.request.data
    #     if 'shipping_address' in requestData and requestData['shipping_address']:
    #         pass
    #     else:
    #         return Response({"error": "Shipping Address is required."}, status=status.HTTP_400_BAD_REQUEST)
    #
    #     if 'billing_address' in requestData and requestData['billing_address']:
    #         pass
    #     else:
    #         return Response({"error": "Billing Address is required."}, status=status.HTTP_400_BAD_REQUEST)

    #
    # serializer_class = OrderSerializer
    # model = serializer_class.Meta.model
    #
    # def __init__(self):
    #     self.cart_base_total_amount = 0
    #     self.cart_final_total_amount = 0
    #     self.campaign_discount_amounts = []
    #     self.campaign_discount_amount = 0
    #     self.coupon_discount_amount = 0
    #     self.delivery_cost = 0
    #     self.cart_items = []
    #     self.discounts = {}
    #     self.checkout_details = {'products': [], 'total': [], 'amount': []}
    #
    # def get_queryset(self):
    #     # queryset = self.model.objects.filter(user=self.request.user)
    #     # return queryset.order_by('-ordered_date')
    #     return self.prepare_cart_for_checkout()
    #
    # def prepare_cart_for_checkout(self):
    #     print("here-------")
    #     self.cart_items = OrderItem.objects.filter(user=self.request.user)
    #     # print(self.cart_items.count())
    #     if not self.cart_items:
    #         return False
    #
    #     self.calculate_cart_base_total_amount()
    #     # self.get_delivery_cost()
    #     # self.get_campaign_discounts()
    #     self.get_coupon_discounts()
    #     # self.calculate_discount_amounts()
    #     # self.get_total_amount_after_discounts()
    #     # self.prepare_checkout_details()
    #
    #     return self.checkout_details
    #
    # def get_delivery_cost(self):
    #     delivery_helper = DeliveryCostHelper(cart_items=self.cart_items)
    #     self.delivery_cost = delivery_helper.calculate_delivery_cost()
    #
    # def calculate_cart_base_total_amount(self):
    #     for cart_item in self.cart_items:
    #         self.cart_base_total_amount += cart_item.product.price * cart_item.quantity
    #
    # def get_coupon_discounts(self):
    #     coupon_helper = CouponHelper(cart_total_amount=self.cart_base_total_amount)
    #     self.discounts['coupons'] = coupon_helper.get_coupon_discounts()
    #
    # def get_campaign_discounts(self):
    #     campaign_helper = CampaignHelper(self.cart_items)
    #     self.discounts['campaigns'] = campaign_helper.get_campaign_discounts()
    #
    # def calculate_discount_amounts(self):
    #
    #     try:
    #         for discount in self.discounts.get('campaigns', []):
    #             if discount.discount_type == 'Amount':
    #                 self.campaign_discount_amounts.append(discount.amount.get('amount'))
    #
    #             if discount.discount_type == 'Rate':
    #                 self.campaign_discount_amounts.append((self.cart_base_total_amount *
    #                                                        discount.amount.get('rate')) / 100)
    #
    #         for discount in self.discounts.get('coupons', []):
    #             self.coupon_discount_amount = (self.cart_base_total_amount * discount.amount.get('rate')) / 100
    #     except Exception as e:
    #         print('Error when trying to calculating discount amounts {0}'.format(str(e)))
    #
    # def get_total_amount_after_discounts(self):
    #
    #     if len(self.campaign_discount_amounts) > 0:
    #         self.campaign_discount_amount = max(self.campaign_discount_amounts)
    #
    #     self.cart_final_total_amount = self.cart_base_total_amount - (
    #             self.campaign_discount_amount + self.coupon_discount_amount)
    #
    #     return self.cart_final_total_amount
    #
    # def prepare_checkout_details(self):
    #     for cart_item in self.cart_items:
    #         self.checkout_details['products'].append({'category_id': cart_item.item.category.id,
    #                                                   'category_name': cart_item.item.category.title,
    #                                                   'product_id': cart_item.item.id,
    #                                                   'product_name': cart_item.item.title,
    #                                                   'quantity': cart_item.quantity,
    #                                                   'unit_price': cart_item.item.price})
    #
    #     self.checkout_details['total'].append({'total_price': self.cart_base_total_amount,
    #                                            'total_discount':
    #                                                self.campaign_discount_amount + self.coupon_discount_amount})
    #
    #     self.checkout_details['amount'].append({'total_amount': self.cart_final_total_amount,
    #                                             'delivery_cost': self.delivery_cost})


# class MyCartItemsAPIView(generics.ListAPIView):
class MyCartItemsAPIView(APIView):
    # serializer_class = OrderItemSerializer
    # model = serializer_class.Meta.model
    def post(self, request, *args, **kwargs):
        try:
            couponCode = self.request.data.get("coupon_code", None)
            queryset = OrderItem.objects.filter(user=self.request.user, order__isnull=True)
            if queryset.count() <= 0:
                return Response({"error": "Your cart is empty."}, status=status.HTTP_400_BAD_REQUEST)

            data = {}
            discount_value = 0
            data['mrp_total'] = queryset.aggregate(Sum('order_amount'))['order_amount__sum']

            if couponCode:
                try:
                    coupons_obj = Coupon.objects.get(user=self.request.user, code=couponCode, redeemed_status=False)
                    discount_value = (data['mrp_total'] * coupons_obj.discount_value) / 100
                except Exception as e:
                    print(e)

            try:
                product_count = queryset.values('seller').annotate(Count("seller")).count()
                delivery_costObj = DeliveryCost.objects.get(pk=1)
                data['delivery_cost'] = delivery_costObj.delivery_cost * product_count
            except Exception as e:
                print(e)

            data['discount_coupon_amount'] = discount_value
            data['payable_amount'] = data['mrp_total'] - discount_value + data['delivery_cost']
            serializer = OrderItemSerializer(queryset, many=True)
            data['order_items'] = serializer.data
            return Response(data)
        except Exception as e:
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
