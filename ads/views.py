from django.shortcuts import render
from rest_framework import generics, status
from .models import Ads
from .serializers import AdsSerializer


# Create your views here.
class ListAdsAPIView(generics.ListAPIView):
    serializer_class = AdsSerializer
    model = serializer_class.Meta.model
    queryset = Ads.objects.all()

    # def get_queryset(self):
    #     queryset = self.model.objects.all()
    #     search = self.request.query_params.get('order')
    #     if search is not None:
    #         queryset = queryset.filter(orderId__icontains=orderId)
    #
    #     return queryset.order_by('-ordered_date')
