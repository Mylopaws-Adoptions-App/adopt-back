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


# Create your views here.


class CategoryListViewMarketPlace(generics.ListAPIView):
    serializer_class = CategorySerializer

    def get_queryset(self):
        queryset = Category.objects.all()
        print(self.request.query_params)
        name = self.request.query_params.get('name')
        parent = self.request.query_params.get('parent')
        if parent is not None:
            queryset = queryset.filter(parent__isnull=True)

        if name is not None:
            queryset = queryset.filter(name__icontains=name)

        return queryset


class ProductsListView(generics.ListAPIView):
    serializer_class = ProductsSerializer

    def get_queryset(self):
        queryset = Product.objects.filter(brand__is_deleted=False, is_deleted=False)
        product_name = self.request.query_params.get('product_name')
        product_type = self.request.query_params.get('product_type')
        category_id = self.request.query_params.get('category_id')
        categories = self.request.query_params.get('categories')
        min_price = self.request.query_params.get('min_price')
        max_price = self.request.query_params.get('max_price')

        if product_name is not None:
            queryset = queryset.filter(name__icontains=product_name)

        if product_type is not None:
            queryset = queryset.filter(product_type=True)

        if categories is not None:
            queryset = queryset.filter(category__name__icontains=categories)

        if category_id is not None:
            queryset = queryset.filter(category__id=category_id)

        if min_price is not None:
            queryset = queryset.filter(Q(price__gte=min_price))

        if max_price is not None:
            queryset = queryset.filter(Q(price__lte=max_price))

        print(queryset.query)
        return queryset


class ProductDetailAPIView(generics.RetrieveAPIView):
    serializer_class = ProductsSerializer

    def get_object(self):
        if self.kwargs.get('id'):
            product_obj = Product.objects.filter(id=self.kwargs.get('id'), is_deleted=False, brand__is_deleted=False)
        else:
            raise ValidationError("Product id was not found in the url.")

        if product_obj.exists():
            return product_obj[0]
        else:
            raise ValidationError("Product does not exist")


class ListCreateAddressAPIView(generics.ListCreateAPIView):
    serializer_class = AddressSerializer
    queryset = Address.objects.all()

    def get_queryset(self):
        queryset = Address.objects.filter(user=self.request.user)
        return queryset

    def perform_create(self, serializer):
        print("Add address------", self.request.user)
        serializer.save(user=self.request.user)


class RetrieveUpdateDestroyAddressAPIView(generics.RetrieveUpdateDestroyAPIView):
    serializer_class = AddressSerializer
    queryset = Address.objects.all()

    def get_queryset(self):
        queryset = Address.objects.filter(user=self.request.user)
        return queryset


'''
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

'''
