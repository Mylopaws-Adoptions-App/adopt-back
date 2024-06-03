import json
import os

import requests
from django.conf import settings
from django.forms import ValidationError
from django.http import Http404, JsonResponse
from django.shortcuts import render
from django.views import View
from rest_framework import generics, status
from rest_framework.response import Response
from rest_framework.views import APIView
from django.contrib.auth import authenticate, login as auth_login
from .paytm import generate_checksum, verify_checksum
from order.models import Order
from .serializers import CreateTransactionSerializer
from .serializers import *
from .PaytmHelper import PaytmPaymentProcess
from django.db.models import Sum, Count
import paytmchecksum


class PaymentVerifiedAPIView(APIView):

    def post(self, request, *args, **kwargs):
        post_mutable = self.request.data
        if 'patym_order_uid' in post_mutable and post_mutable['patym_order_uid'] != "":
            try:
                patym_order_uid = self.request.data.get("patym_order_uid", None)
                order_obj = Order.objects.filter(patym_order_uid=patym_order_uid)
                if order_obj.count() <= 0:
                    return Response({"error": "Paytm Order id is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

            except Exception as e:
                print(e)
                return Response({"error": "Paytm Order id is imaginary."}, status=status.HTTP_400_BAD_REQUEST)

        else:
            return Response({"error": "Paytm Order id is required."}, status=status.HTTP_400_BAD_REQUEST)

        process = PaytmPaymentProcess()
        response = process.verify_payment(patym_order_uid)
        # if len(response) <= 0:
        #     return Response({"error": "Paytm transaction has not found."}, status=status.HTTP_404_NOT_FOUND)
        # else:
        #     response = self.savePaymentTransaction(response, order_obj)

        return Response(response, status=status.HTTP_200_OK)

    def savePaymentTransaction(self, response, order_obj):
        data = {}
        # print('-------------------------------', self.request.user.id)
        payment_status = data['payment_status'] = response['body']['resultInfo']['resultStatus']
        data['txnId'] = response['body']['txnId']
        data['patym_order_uid'] = response['body']['orderId']
        data['txnAmount'] = response['body']['txnAmount']
        data['txnDate'] = response['body']['txnDate']
        data['user'] = self.request.user.id
        data['checksum'] = response['head']['signature']
        data['patym_response'] = json.dumps(response)
        # print('data--------', data)

        serializer = CreateTransactionSerializer(data=data)
        if serializer.is_valid():
            serializer.save()

            # Save order status
            self.UpdateOrderStatus(order_obj, payment_status)
        else:
            print(serializer.errors)

        data = serializer.data
        data.pop('patym_response')
        return data

    def UpdateOrderStatus(self, obj, payment_status):
        try:
            payment_status = 'Verified' if payment_status == 'TXN_SUCCESS' else 'Failed'
            payment_status = 'Verified' if payment_status == 'TXN_SUCCESS' else 'Failed'
            obj.update(payment_status=payment_status)
        except Exception as e:
            print(e)


class PaymentAPIView(generics.CreateAPIView):
    serializer_class = CreateTransactionSerializer

    def create(self, request, *args, **kwargs):
        user = request.user
        amount = int(request.data.get("amount", 0))
        merchant_key = settings.PAYTM_SECRET_KEY
        transaction = PaymentTransaction.objects.create(user=request.user, txnAmount=amount)
        transaction.order_id = transaction.made_on.strftime("PAY2ME%Y%m%dODR") + str(
            transaction.id
        )
        staging = request.data.get("staging", False)
        paytmParams = dict()
        paytmParams["body"] = {
            "requestType": "Payment",
            "mid": settings.PAYTM_MERCHANT_ID,
            "websiteName": 'settings.PAYTM_WEBSITE',
            "orderId": transaction.order_id,
            "txnAmount": {
                "value": str(amount),
                "currency": "INR",
            },
            "userInfo": {
                "custId": "CUST_" + str(user.username),
                "mobile": 9929016319,
            },
        }
        if staging:
            paytmParams["body"]["callbackUrl"] = f"https://securegw-stage.paytm.in/theia/paytmCallback?ORDER_ID={transaction.order_id}"
        else:
            paytmParams["body"]["callbackUrl"] = f"https://securegw.paytm.in/theia/paytmCallback?ORDER_ID={transaction.order_id}"
        transaction.save()
        checksum = paytmchecksum.generateSignature(
            json.dumps(paytmParams["body"]), merchant_key
        )
        transaction.checksum = checksum
        transaction.save()
        paytmParams["head"] = {"signature": checksum}
        post_data = json.dumps(paytmParams)

        # for Staging
        url = (
                "https://securegw-stage.paytm.in/theia/api/v1/initiateTransaction?mid="
                + settings.PAYTM_MERCHANT_ID
                + "&orderId="
                + transaction.order_id
        )
        print(transaction.order_id)
        # url = "https://securegw.paytm.in/theia/api/v1/initiateTransaction?mid=YOUR_MID_HERE&orderId=ORDERID_98765"
        response = requests.post(
            url, data=post_data, headers={"Content-type": "application/json"}
        ).json()

        print(response["body"])
        if "txnToken" in response["body"]:
            token = response["body"]["txnToken"]
        else:
            return Response(response, status=status.HTTP_400_BAD_REQUEST)
        transaction.token = token
        transaction.save()
        serializer = CreateTransactionSerializer(transaction).data
        return Response(
            {"txnToken": token, **serializer}, status=status.HTTP_201_CREATED
        )


class UpdateTransactionAPIView(generics.UpdateAPIView):
    serializer_class = CreateTransactionSerializer

    def get_object(self):
        if self.kwargs.get("id"):
            activity = Transaction.objects.filter(
                order_id=self.kwargs.get("id")
            ).exclude(status="Rejected")
        else:
            raise ValidationError("Transaction id was not passed in the url")
        if activity.exists():
            return activity[0]
        else:
            raise Http404

    def update(self, request, *args, **kwargs):
        transaction = self.get_object()
        paytmParams = dict()

        paytmParams["body"] = {
            "mid": settings.PAYTM_MERCHANT_ID,
            "orderId": transaction.order_id,
        }
        checksum = paytmchecksum.generateSignature(
            json.dumps(paytmParams["body"]), settings.PAYTM_SECRET_KEY
        )
        paytmParams["head"] = {"signature": checksum}
        post_data = json.dumps(paytmParams)
        url = "https://securegw-stage.paytm.in/v3/order/status"  # for staging remove -stage during production
        response = requests.post(
            url, data=post_data, headers={"Content-type": "application/json"}
        ).json()
        status_real = response["body"]["resultInfo"]["resultStatus"]
        print(status_real)
        print(request.data.get("status", "not"))
        if (
                status_real == "TXN_FAILURE"
                and request.data.get("status", "not") == "Approved"
        ):
            return Response("Transaction not done", status=status.HTTP_400_BAD_REQUEST)
        return super().update(request, *args, **kwargs)


class CallbackAPIView(generics.ListAPIView):
    serializer_class = CreateTransactionSerializer
    permission_classes = []
    queryset = PaymentTransaction.objects.filter()

    def post(self, request, *args, **kwargs):
        print(request.data)
        print("yes")
        order_id = request.data.get("ORDERID")
        body = {"mid": settings.PAYTM_MERCHANT_ID, "orderId": order_id}
        checksum = request.data.get("CHECKSUMHASH")
        transaction = PaymentTransaction.objects.filter(order_id=order_id).first()
        paytmParams = dict()
        paytmParams = dict(request.data)
        paytmChecksum = paytmParams["CHECKSUMHASH"][0]
        for key in paytmParams:
            paytmParams[key] = paytmParams[key][0]
        isVerifySignature = paytmchecksum.verifySignature(
            paytmParams, settings.PAYTM_SECRET_KEY, paytmChecksum
        )
        print(isVerifySignature, checksum)
        if isVerifySignature:
            transaction.status = request.data.get("STATUS")
        transaction.save()
        return Response(CreateTransactionSerializer(transaction).data)


class PaymentView(View):
    def get(self, request, id):
        transaction = PaymentTransaction.objects.get(order_id=id)
        token = transaction.token
        return render(
            request,
            "payments.html",
            {
                "token": token,
                "mid": settings.PAYTM_MERCHANT_ID,
                "order_id": transaction.order_id,
            },
        )


class UserTransactionListAPIView(generics.ListAPIView):
    serializer_class = ListTransactionSerializer

    def get_queryset(self):
        queryset = PaymentTransaction.objects.filter(made_by=self.request.user)
        return queryset


def verify_payment(request):
    import requests
    import json

    # import checksum generation utility
    # You can get this utility from https://developer.paytm.com/docs/checksum/
    import PaytmChecksum

    paytmParams = dict()

    paytmParams["body"] = {
        "requestType": "Payment",
        "mid": settings.PAYTM_MERCHANT_ID,
        "websiteName": settings.PAYTM_WEBSITE,
        "orderId": "ORDERID_987651",
        "callbackUrl": "http://127.0.0.1:8000/callback/",
        "txnAmount": {
            "value": "1.00",
            "currency": "INR",
        },
        "userInfo": {
            "custId": "CUST_001",
        },
    }

    # Generate checksum by parameters we have in body
    # Find your Merchant Key in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
    checksum = PaytmChecksum.generateSignature(json.dumps(paytmParams["body"]), "YOUR_MERCHANT_KEY")

    paytmParams["head"] = {
        "signature": checksum
    }

    post_data = json.dumps(paytmParams)

    # for Staging
    url = "https://securegw-stage.paytm.in/theia/api/v1/initiateTransaction?mid=YOUR_MID_HERE&orderId=ORDERID_98765"


def initiate_payment(request):
    if request.method == "GET":
        return render(request, 'payments/pay.html')
    try:
        username = request.POST['username']
        password = request.POST['password']
        # amount = int(request.POST['amount'])
        patym_order_uid = request.POST['patym_order_uid']
        user = authenticate(request, username=username, password=password)
        print(user)
        if user is None:
            raise ValueError
        auth_login(request=request, user=user)
    except Exception as e:
        print(e)
        return render(request, 'payments/pay.html', context={'error': 'Wrong Accound Details or amount'})

    try:
        PaymentTransaction.objects.get(patym_order_uid=patym_order_uid)
        raise serializers.ValidationError('This transaction is already processed!')
    except ObjectDoesNotExist as e:
        pass
    try:
        print('i am here--------------------')
        order = Order.objects.filter(user=user, patym_order_uid=patym_order_uid)
        amount = order.aggregate(Sum('payable_amount'))['payable_amount__sum']

    except Exception as e:
        print(e)
        raise ValueError

    # transaction = PaymentTransaction.objects.create(user=user, txnAmount=amount)
    # transaction.save()
    merchant_key = settings.PAYTM_SECRET_KEY

    params = (
        ('MID', settings.PAYTM_MERCHANT_ID),
        ('ORDER_ID', patym_order_uid),
        ('CUST_ID', str(order[0].user.username)),
        ('TXN_AMOUNT', str(amount)),
        ('CHANNEL_ID', settings.PAYTM_CHANNEL_ID),
        ('WEBSITE', settings.PAYTM_WEBSITE),
        # ('EMAIL', request.user.email),
        # ('MOBILE_N0', '9911223388'),
        ('INDUSTRY_TYPE_ID', settings.PAYTM_INDUSTRY_TYPE_ID),
        ('CALLBACK_URL', 'http://127.0.0.1:8000/api/payments/callback/'),
        # ('PAYMENT_MODE_ONLY', 'NO'),
    )

    print(params)

    paytm_params = dict(params)
    checksum = generate_checksum(paytm_params, merchant_key)

    # transaction.checksum = checksum
    # transaction.save()

    paytm_params['CHECKSUMHASH'] = checksum
    print('SENT: ', checksum)
    return render(request, 'payments/redirect.html', context=paytm_params)


from django.views.decorators.csrf import csrf_exempt


@csrf_exempt
def callback(request):
    if request.method == 'POST':
        received_data = dict(request.POST)
        print("callback")
        print(received_data)
        paytm_params = {}
        paytm_checksum = received_data['CHECKSUMHASH'][0]
        for key, value in received_data.items():
            if key == 'CHECKSUMHASH':
                paytm_checksum = value[0]
            else:
                paytm_params[key] = str(value[0])
        # Verify checksum
        is_valid_checksum = verify_checksum(paytm_params, settings.PAYTM_SECRET_KEY, str(paytm_checksum))
        if is_valid_checksum:
            received_data['message'] = "Checksum Matched"
        else:
            received_data['message'] = "Checksum Mismatched"
            return render(request, 'payments/callback.html', context=received_data)
        return render(request, 'payments/callback.html', context=received_data)


# Work on 20-05-2023
class InitiateTransactionAPIView(APIView):
    def post(self, request, *args, **kwargs):
        post_mutable = self.request.data
        print(post_mutable)
        staging = request.data.get("staging", False)
        paytmParams = dict()
        paytmParams["body"] = {
            "requestType": "Payment",
            "mid": settings.PAYTM_MERCHANT_ID,
            "websiteName": settings.PAYTM_WEBSITE,
            "orderId": post_mutable["orderId"],
            "txnAmount": {
                "value": post_mutable["txnAmount"],
                "currency": post_mutable["txnCurrency"],
            },
            "userInfo": {
                "custId": post_mutable["custmerId"],
            },
        }
        if staging:
            paytmParams["body"]["callbackUrl"] = f"https://securegw-stage.paytm.in/theia/paytmCallback?ORDER_ID={post_mutable['orderId']}"
        else:
            paytmParams["body"]["callbackUrl"] = f"https://securegw.paytm.in/theia/paytmCallback?ORDER_ID={post_mutable['orderId']}"

        # Generate checksum by parameters we have in body
        # Find your Merchant Key in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
        checksum = paytmchecksum.generateSignature(json.dumps(paytmParams["body"]), settings.PAYTM_SECRET_KEY)

        paytmParams["head"] = {
            "signature": checksum
        }

        post_data = json.dumps(paytmParams)
        
        if staging:
            # for Staging
            url = "https://securegw-stage.paytm.in/theia/api/v1/initiateTransaction?mid={MID}&orderId={OID}".format(
                MID=settings.PAYTM_MERCHANT_ID, OID=post_mutable["orderId"])
        else:
            # for Production
            url = "https://securegw.paytm.in/theia/api/v1/initiateTransaction?mid={MID}&orderId={OID}".format(
                MID=settings.PAYTM_MERCHANT_ID, OID=post_mutable["orderId"])

        # for Staging
        #url = "https://securegw-stage.paytm.in/theia/api/v1/initiateTransaction?mid={MID}&orderId={OID}".format(
        #    MID=settings.PAYTM_MERCHANT_ID, OID=post_mutable["orderId"])

        print("URL--->", url)
        print("post_data--->", post_data)
        # for Production
        # url = "https://securegw.paytm.in/theia/api/v1/initiateTransaction?mid=YOUR_MID_HERE&orderId=ORDERID_98765"
        response = requests.post(url, data=post_data, headers={"Content-type": "application/json"}).json()
        print(response)

        return Response(response, status=status.HTTP_200_OK)
