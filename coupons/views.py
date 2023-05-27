from django.shortcuts import render
from rest_framework import generics, status
from rest_framework.response import Response
from rest_framework.views import APIView
from django.core.exceptions import ObjectDoesNotExist
from django.forms import ValidationError
from django.db.models import Q
from .serializers import *
from .models import *
from user.models import Address
from user.serializers import AddressSerializer
from rest_framework.exceptions import ValidationError
from django.core.validators import validate_integer
from datetime import datetime, timedelta, time


class ListCouponAPIView(generics.ListAPIView):
    serializer_class = CouponSerializer

    def get_queryset(self):
        queryset = Coupon.objects.filter(user=self.request.user.id)
        print(self.request.user)
        # queryset = queryset.filter(
        #     (Q(bound=True) & Q(user=self.request.user.id) | Q(expires__gte=datetime.now()) & Q(user__isnull=True))
        # )
        # print(queryset.query)

        return queryset

    # def perform_create(self, serializer):
    #     # Assign the user who created the movie
    #     serializer.save(user=self.request.user)


# class CouponRedeemAPIView(generics.RetrieveAPIView):
#     serializer_class = CouponSerializer
#
#     def get_queryset(self, id):
#         print(id)
#         queryset = Coupon.objects.get(user=self.request.user.id)
#
#         return queryset

class CouponRedeemAPIView(APIView):

    def post(self, request):
        print(self.request.user)
        print(request.data['coupon_code'])
        if "coupon_code" in request.data and request.data['coupon_code'] != "":
            try:
                coupon_code = request.data.get('coupon_code')
                couponCodeObj = Coupon.objects.get(user=self.request.user, code=coupon_code, redeemed_status=False)
                return Response({"message": "Coupon code is redeemed successfully."}, status=status.HTTP_200_OK)
            except Exception as e:
                return Response({"error": "Coupon code is already redeemed."}, status=status.HTTP_400_BAD_REQUEST)
        else:
            return Response({"error": "Coupon code is required."}, status=status.HTTP_400_BAD_REQUEST)


        # pet = Pet.objects.get(id=pk, rescuer=request.user)
        # pet.owner = User.objects.filter(
        #     id=request.data['owner'], profile__job="Owner").exclude(id=request.user.id).first()
        # pet.save()
        # if not pet.owner:
        #     return Response({"error": "User does not exist or is not an owner"}, status=status.HTTP_400_BAD_REQUEST)


# class CouponRedeemAPIView(generics.CreateAPIView):
#     serializer_class = ClaimedCouponSerializer
#     queryset = ClaimedCoupon.objects.all()
#     def perform_create(self, serializer):
#         # Assign the user who created the coupon claimed
#         serializer.save(user=self.request.user)
#
# class ClaimedCouponDeleteAPIView(generics.DestroyAPIView):
#     serializer_class = ClaimedCouponSerializer
#     queryset = ClaimedCoupon.objects.all()
#
#     # def get_queryset(self):
#     #     queryset = ClaimedCoupon.objects.all()
#     #     return queryset
#
#     # def perform_destroy(self, instance):
#         # instance.delete_flag = True
#         # instance.save()
#
#     def destroy(self, request, *args, **kwargs):
#         # print('--------------------------')
#         # try:
#         #     ClaimedCoupon.objects.get(pk=kwargs['pk'])
#         # except ObjectDoesNotExist:
#         #     return Response({"Details not found."}, status=status.HTTP_404_NOT_FOUND)
#
#         # print(args)
#         # print(self.request.user)
#         # print(kwargs['pk'])
#         instance = self.get_object()
#         # print(instance.id)
#         # print(instance.user, self.request.user)
#         # print(instance.user == self.request.user)
#
#         if instance.user != self.request.user:
#             return Response({"You are tried to delete invalid coupon code."}, status=status.HTTP_403_FORBIDDEN)
#
#         if instance.redeemed_status:
#             return Response({"You can't delete coupon code."}, status=status.HTTP_403_FORBIDDEN)
#
#         # self.perform_destroy(instance)
#         return Response(status=status.HTTP_204_NO_CONTENT)
