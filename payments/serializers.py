from rest_framework import serializers

from user.serializers import ProfileSerializer

from .models import *
from order.models import Order
from .PaytmHelper import PaytmPaymentProcess
from django.core.exceptions import ObjectDoesNotExist
from utils.sendsms import send_sms


class CreateTransactionSerializer(serializers.ModelSerializer):
    class Meta:
        model = PaymentTransaction
        fields = "__all__"
        # read_only_fields = ("static_id", "patym_response", "checksum")

    def create(self, validated_data):
        errors = []
        try:
            order_obj = Order.objects.filter(patym_order_uid=validated_data['patym_order_uid'])
            if order_obj.count() <= 0:
                errors.append({"error": "Imaginary paytm order uid not allowed!"})

            # else:
            #     try:
            #         for order_item in order_obj:
            #             seller = order_item.order_details.all().distinct('seller')
            #             if seller.count() > 0:
            #                 seller_info = seller[0].seller
            #                 buyer_info = seller[0].user
            #                 if seller_info.is_seller:
            #                     customer_name = buyer_info.first_name + " " + buyer_info.last_name
            #                     order_address = order_item.order_addresses.all()
            #                     if order_address.count() > 0:
            #                         address = order_address.first().city
            #                     else:
            #                         address = 'No found'
            #                     msg = 'A new order is placed by ' + customer_name \
            #                           + ' to be delivered in ' + address + '.Order Id is: ' + order_item.order_id \
            #                           + '. Please confirm the order on your seller account.'
            #                     phone = str(seller_info.username)
            #                     print(phone, msg)
            #                     send_sms(phone, msg)
            #     except Exception as e:
            #         print(e)

        except ObjectDoesNotExist as e:
            raise serializers.ValidationError('Imaginary paytm order uid not allowed!')

        try:
            PaymentTransaction.objects.get(patym_order_uid=validated_data['patym_order_uid'])
            errors.append({"error": "This transaction is already processed!"})
        except Exception as e:
            print(e)
            pass

        try:
            process = PaytmPaymentProcess()
            response = process.verify_payment(validated_data['patym_order_uid'])
            if len(response) <= 0:
                errors.append({"error": "Paytm transaction has not found."})

            if validated_data['txnId'] != response['body']['txnId']:
                errors.append({"error": "Paytm transaction should be match."})
            elif response['body']['resultInfo']['resultStatus'] == 'TXN_FAILURE':
                errors.append({"error": response['body']['resultInfo']['resultMsg']})

        except Exception as e:
            print(e)

        if errors:
            raise serializers.ValidationError(errors)

        validated_data['payment_status'] = 'TXN_SUCCESS'
        order_obj.update(order_status='confirmed', payment_status='Verified')

        try:
            for order_item in order_obj:
                seller = order_item.order_details.all().distinct('seller')
                if seller.count() > 0:
                    # print(order_item.order_addresses.all().first().city)
                    seller_info = seller[0].seller
                    buyer_info = seller[0].user
                    if seller_info.is_seller:
                        customer_name = buyer_info.first_name + " " + buyer_info.last_name
                        order_address = order_item.order_addresses.all()
                        if order_address.count() > 0:
                            address = order_address.first().city
                        else:
                            address = 'No found'
                        msg = 'A new order is placed for by ' + customer_name \
                              + ' to be delivered in ' + address + '.Order Id is: ' + order_item.order_id \
                              + '. Please confirm the order on your seller account.'
                        phone = '+91' + str(seller_info.username)
                        print(phone, msg)
                        send_sms(phone, msg)
        except Exception as e:
            print(e)
        return PaymentTransaction.objects.create(user=validated_data.pop("user"), **validated_data)


class ListTransactionSerializer(serializers.ModelSerializer):
    profile = ProfileSerializer

    class Meta:
        model = PaymentTransaction
        fields = "__all__"
        read_only_fields = ("static_id", "order_id", "user", "checksum")
