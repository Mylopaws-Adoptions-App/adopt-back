from django.shortcuts import render
from rest_framework import generics, status
from rest_framework.response import Response
from rest_framework.views import APIView
from .serializers import *
from .models import *
# Create your views here.


class CategoryListView(generics.ListAPIView):
    queryset = Category.objects.all()
    serializer_class = CategorySerializer


class TagListView(generics.ListAPIView):
    queryset = Tag.objects.all()
    serializer_class = TagSerializer


class ItemListAPIView(APIView):

    def prep(self, querset, request):
        if request.GET.get('tag'):
            querset = querset.filter(tags__name=request.GET.get('tag'))
        return querset

    def get(self, request):
        category = Category.objects.get(id=request.GET.get('category'))
        if category.is_service:
            services = Service.objects.filter(category=category)
            services = self.prep(services, request)
            return Response(ServiceSerializer(services, many=True).data)
        consumables = Consumable.objects.filter(category=category)
        consumables = self.prep(consumables, request)
        return Response(ConsumableSerializer(consumables, many=True).data)


class ItemDetailAPIView(APIView):

    def get(self, request, pk):
        service = Service.objects.first(static_id=pk)
        if service:
            return Response(ServiceDetailSerializer(service).data)
        consumable = Consumable.objects.first(static_id=pk) 
        return Response(ConsumableDetailSerializer(consumable).data)



