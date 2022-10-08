import json
import os

import paytmchecksum
import requests
from django.conf import settings
from django.forms import ValidationError
from django.http import Http404, JsonResponse
from django.shortcuts import render
from django.views import View
from rest_framework import generics, status
from rest_framework.response import Response
from rest_framework.views import APIView

from .serializers import *

class PaymentAPIView(generics.CreateAPIView):
    serializer_class = CreateTransactionSerializer

    def create(self, request, *args, **kwargs):
        user = request.user
        amount = int(request.data.get("amount", 0))
        merchant_key = settings.PAYTM_SECRET_KEY
        transaction = Transaction.objects.create(profile=user.profile, amount=amount)
        transaction.order_id = transaction.made_on.strftime("PAY2ME%Y%m%dODR") + str(
            transaction.id
        )
        paytmParams = dict()
        paytmParams["body"] = {
            "requestType": "Payment",
            "mid": settings.PAYTM_MERCHANT_ID,
            "websiteName": settings.PAYTM_WEBSITE,
            "orderId": transaction.order_id,
            "txnAmount": {
                "value": str(amount),
                "currency": "INR",
            },
            "callbackUrl": "http://127.0.0.1:8000/misc/callback/",
            "userInfo": {
                "custId": "CUST_" + str(user.profile.static_id),
                "mobile": 9811370404,
            },
        }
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
    queryset = Transaction.objects.filter()

    def post(self, request, *args, **kwargs):
        print(request.data)
        print("yes")
        order_id = request.data.get("ORDERID")
        body = {"mid": settings.PAYTM_MERCHANT_ID, "orderId": order_id}
        checksum = request.data.get("CHECKSUMHASH")
        transaction = Transaction.objects.filter(order_id=order_id).first()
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
        transaction = Transaction.objects.get(order_id=id)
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
        queryset = Transaction.objects.filter(made_by=self.request.user)
        return queryset