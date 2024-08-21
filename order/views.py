from django.shortcuts import render
from rest_framework import generics, status
from .models import *
from coupons.models import *
from user.models import Profile
from pricecalculator.models import Ride
from dogwalker.models import Walk
from grooming.models import GroomingOrder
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
from payments.models import PaymentTransaction
from payments.serializers import CreateTransactionSerializer
from utils.sendsms import send_sms
from django.contrib.auth import get_user_model

class ListCreateItemsAPIView(generics.CreateAPIView):
    serializer_class = OrderItemSerializer
    queryset = OrderItem.objects.all()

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
            try:
                seller = instance.order_details.all().distinct('seller')
                if seller.count() > 0:
                    seller_info = seller[0].seller
                    buyer_info = seller[0].user
                    if seller_info.is_seller:
                        customer_name = buyer_info.first_name + " " + buyer_info.last_name
                        msg = 'The order by ' + customer_name \
                              + ' is cancelled. Order id is: ' + instance.order_id \
                              + '. Please take necessary steps and update the progress in your seller account'
                        phone = str(seller_info.username)
                        print(phone, msg)
                        send_sms(phone, msg)
            except Exception as e:
                print(e)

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

        discount_value = 0
        if 'coupon_code' in post_mutable and post_mutable['coupon_code'] != "":
            try:
                coupons_obj = Coupon.objects.get(user=self.request.user, code=post_mutable['coupon_code'],
                                                 redeemed_status=False)
                print(coupons_obj.id)
                post_mutable['coupon'] = coupons_obj.id
                response['discount_coupon_amount'] = round(
                    ((response['mrp_total'] * coupons_obj.discount_value) / 100), 2)
                coupons_obj.redeemed_status = True
                coupons_obj.save()

                discount_value = coupons_obj.discount_value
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
                    ((post_mutable['mrp_total'] * discount_value) / 100), 2)
                post_mutable['payable_amount'] = post_mutable['mrp_total'] - post_mutable['discount_coupon_amount'] + \
                                                 delivery_cost

                post_mutable['user'] = self.request.user.id
                post_mutable["seller"] = i["seller_id"]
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

                    try:
                        order_item_update = OrderItem.objects.filter(user=self.request.user, order__isnull=True,
                                                                     seller_id=i['seller_id'])
                        order_item_update.update(order=serializer.data['id'])
                    except Exception as e:
                        print(e)
                else:
                    print(serializer.errors)

            order = Order.objects.filter(patym_order_uid=response['patym_order_uid'])
            response['payable_amount'] = order.aggregate(Sum('payable_amount'))['payable_amount__sum']

            serializer = OrderListSerializer(order, many=True)
            response['order'] = serializer.data
            return Response(response, status=status.HTTP_201_CREATED)
        except Exception as e:
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


class MyCartItemsAPIView(APIView):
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
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


class OrderProcessAPIView(generics.CreateAPIView):
    serializer_class = CreateTransactionSerializer
    queryset = PaymentTransaction.objects.all()

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class SendSMSAPIView(generics.RetrieveAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model
    lookup_field = 'order_id'
    queryset = model.objects.all()

    def get_queryset(self):
        phone = self.request.GET.get('phone', None)
        msg = self.request.GET.get('message', None)
        try:
            import boto3
            from django.conf import settings
            client = boto3.client(
                "sns",
                aws_access_key_id=settings.AWS_ACCESS_KEY_ID,
                aws_secret_access_key=settings.AWS_SECRET_ACCESS_KEY,
                region_name=settings.AWS_SES_REGION_NAME,
            )
            # # sns = boto3.client('sns', region_name='ap-south-1')
            number = '+91' + str(phone)
            print(number, msg)

            client.publish(PhoneNumber=number, Message=msg)

            # send_sms(number, msg)

            queryset = self.model.objects.filter(user=self.request.user, payment_status='Verified')
            return queryset.order_by('-ordered_date')
            # return Response({"success": "Paytm Order id is imaginary."}, status=status.HTTP_200_OK)

        except Exception as e:
            print('hiiiiiiiiiiiii', str(e))
            return Response({"error": "Error."}, status=status.HTTP_400_BAD_REQUEST)


class CreateRideOrderAPIView(generics.CreateAPIView):
    serializer_class = OrderSerializer

    def create(self, request, *args, **kwargs):
        post_mutable = self.request.data.copy()
        response = {}
        try:
            ride = Ride.objects.filter(customer=self.request.user.profile.id, order__isnull=True)
            if ride.count() <= 0:
                return Response({"error": "No ride found."}, status=status.HTTP_400_BAD_REQUEST)
            ride = ride.first()
            response["mrp_total"] = ride.total_price
            post_mutable["mrp_total"] = ride.total_price
        except Exception as e:
            print(e)
            return Response({"error": f"Internal Server Error: {e}", }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

        if 'coupon_code' in post_mutable and post_mutable['coupon_code'] != "":
            try:
                coupons_obj = Coupon.objects.get(user=self.request.user, code=post_mutable['coupon_code'],
                                                 redeemed_status=False)
                post_mutable['coupon'] = coupons_obj.id
                response['discount_coupon_amount'] = round(
                    ((response['mrp_total'] * coupons_obj.discount_value) / 100), 2)
                coupons_obj.redeemed_status = True
                coupons_obj.save()

                discount_value = coupons_obj.discount_value
            except Exception as e:
                print(e)
                return Response({"error": "Coupon code is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

        try:
            response['patym_order_uid'] = post_mutable["patym_order_uid"] = uuid.uuid4().hex
            response['delivery_cost'] = post_mutable['delivery_cost'] = 0
            if "coupon_code" in post_mutable and post_mutable["coupon_code"] != "":
                post_mutable['discount_coupon_amount'] = round(
                    ((post_mutable['mrp_total'] * discount_value) / 100), 2)
            else:
                post_mutable['discount_coupon_amount'] = 0
            post_mutable['payable_amount'] = post_mutable['mrp_total'] - post_mutable['discount_coupon_amount']
            
            User = get_user_model()
            dummy_user, _ = User.objects.get_or_create(username='dummy_seller')
            dummy_profile, _ = Profile.objects.get_or_create(
                user=dummy_user,
                defaults={
                    'job': 'Existing',
                    'name': 'Dummy Seller',
                    'email': 'dummy@example.com',
                    'hide': True
                }
            )
            post_mutable["seller"] = dummy_profile.user.id
            post_mutable['user'] = self.request.user.id
            post_mutable['order_id'] = datetime.datetime.now().strftime("%s")
            serializer = OrderSerializer(data=post_mutable)
            if serializer.is_valid():
                serializer.save()
            else:
                print(serializer.errors)
            response['user'] = self.request.user.profile.id
            order = Order.objects.filter(patym_order_uid=response['patym_order_uid'])
            order = order.first()
            category = Category.objects.get(name='Intracity')
            order.category = category
            order.save()
            response['payable_amount'] = order.payable_amount
            ride.order = order
            ride.save()
            return Response(response, status=status.HTTP_201_CREATED)
        except Exception as e:
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
        

class CreateWalkOrderAPIView(generics.CreateAPIView):
    serializer_class = OrderSerializer

    def create(self, request, *args, **kwargs):
        post_mutable = self.request.data.copy()
        response = {}
        try:
            walk = Walk.objects.filter(customer=self.request.user.profile.id, order__isnull=True)
            if walk.count() <= 0:
                return Response({"error": "No walk found."}, status=status.HTTP_400_BAD_REQUEST)
            walk = walk.first()
            response["mrp_total"] = walk.total_price
            post_mutable["mrp_total"] = walk.total_price
        except Exception as e:
            print(e)
            return Response({"error": f"Internal Server Error: {e}", }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

        if 'coupon_code' in post_mutable and post_mutable['coupon_code'] != "":
            try:
                coupons_obj = Coupon.objects.get(user=self.request.user, code=post_mutable['coupon_code'],
                                                 redeemed_status=False)
                post_mutable['coupon'] = coupons_obj.id
                response['discount_coupon_amount'] = round(
                    ((response['mrp_total'] * coupons_obj.discount_value) / 100), 2)
                coupons_obj.redeemed_status = True
                coupons_obj.save()

                discount_value = coupons_obj.discount_value
            except Exception as e:
                print(e)
                return Response({"error": "Coupon code is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

        try:
            response['patym_order_uid'] = post_mutable["patym_order_uid"] = uuid.uuid4().hex
            response['delivery_cost'] = post_mutable['delivery_cost'] = 0
            if "coupon_code" in post_mutable and post_mutable["coupon_code"] != "":
                post_mutable['discount_coupon_amount'] = round(
                    ((post_mutable['mrp_total'] * discount_value) / 100), 2)
            else:
                post_mutable['discount_coupon_amount'] = 0
            post_mutable['payable_amount'] = post_mutable['mrp_total'] - post_mutable['discount_coupon_amount']
            
            User = get_user_model()
            dummy_user, _ = User.objects.get_or_create(username='dummy_seller')
            dummy_profile, _ = Profile.objects.get_or_create(
                user=dummy_user,
                defaults={
                    'job': 'Existing',
                    'name': 'Dummy Seller',
                    'email': 'dummy@example.com',
                    'hide': True
                }
            )
            post_mutable["seller"] = dummy_profile.user.id
            post_mutable['user'] = self.request.user.id
            post_mutable['order_id'] = datetime.datetime.now().strftime("%s")
            serializer = OrderSerializer(data=post_mutable)
            if serializer.is_valid():
                serializer.save()
            else:
                print(serializer.errors)
            response['user'] = self.request.user.profile.id
            order = Order.objects.filter(patym_order_uid=response['patym_order_uid'])
            order = order.first()
            category, _ = Category.objects.get_or_create(name='Dog-Walker')
            order.category = category
            order.save()
            response['payable_amount'] = order.payable_amount
            walk.order = order
            walk.save()
            return Response(response, status=status.HTTP_201_CREATED)
        except Exception as e:
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


class CreateGroomOrderAPIView(generics.CreateAPIView):
    serializer_class = OrderSerializer

    def create(self, request, *args, **kwargs):
        post_mutable = self.request.data.copy()
        response = {}
        try:
            groom = GroomingOrder.objects.filter(customer=self.request.user.profile.id, order__isnull=True)
            if groom.count() <= 0:
                return Response({"error": "No grooming order found."}, status=status.HTTP_400_BAD_REQUEST)
            groom = groom.first()
            response["mrp_total"] = groom.total_price
            post_mutable["mrp_total"] = groom.total_price
        except Exception as e:
            print(e)
            return Response({"error": f"Internal Server Error: {e}", }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

        if 'coupon_code' in post_mutable and post_mutable['coupon_code'] != "":
            try:
                coupons_obj = Coupon.objects.get(user=self.request.user, code=post_mutable['coupon_code'],
                                                 redeemed_status=False)
                post_mutable['coupon'] = coupons_obj.id
                response['discount_coupon_amount'] = round(
                    ((response['mrp_total'] * coupons_obj.discount_value) / 100), 2)
                coupons_obj.redeemed_status = True
                coupons_obj.save()

                discount_value = coupons_obj.discount_value
            except Exception as e:
                print(e)
                return Response({"error": "Coupon code is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

        try:
            response['patym_order_uid'] = post_mutable["patym_order_uid"] = uuid.uuid4().hex
            response['delivery_cost'] = post_mutable['delivery_cost'] = 0
            if "coupon_code" in post_mutable and post_mutable["coupon_code"] != "":
                post_mutable['discount_coupon_amount'] = round(
                    ((post_mutable['mrp_total'] * discount_value) / 100), 2)
            else:
                post_mutable['discount_coupon_amount'] = 0
            post_mutable['payable_amount'] = post_mutable['mrp_total'] - post_mutable['discount_coupon_amount']
            
            User = get_user_model()
            dummy_user, _ = User.objects.get_or_create(username='dummy_seller')
            dummy_profile, _ = Profile.objects.get_or_create(
                user=dummy_user,
                defaults={
                    'job': 'Existing',
                    'name': 'Dummy Seller',
                    'email': 'dummy@example.com',
                    'hide': True
                }
            )
            post_mutable["seller"] = dummy_profile.user.id
            post_mutable['user'] = self.request.user.id
            post_mutable['order_id'] = datetime.datetime.now().strftime("%s")
            serializer = OrderSerializer(data=post_mutable)
            if serializer.is_valid():
                serializer.save()
            else:
                print(serializer.errors)
            response['user'] = self.request.user.profile.id
            order = Order.objects.filter(patym_order_uid=response['patym_order_uid'])
            order = order.first()
            category, _ = Category.objects.get_or_create(name='Grooming')
            order.category = category
            order.save()
            response['payable_amount'] = order.payable_amount
            groom.order = order
            groom.save()
            return Response(response, status=status.HTTP_201_CREATED)
        except Exception as e:
            print(e)
            return Response({"error": "Internal Server Error"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)