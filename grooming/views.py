from rest_framework import status, serializers
from .serializers import GroomingRegistrationSerializer, GroomerSerializer, GroomingOrderSerializer, GroomingProductSerializer
from .models import GroomingRegistration, Groomer, GroomingOrder, GroomingProducts
from user.models import Profile, Address
from rest_framework.views import APIView
from rest_framework.authtoken.models import Token
from rest_framework.response import Response
from rest_framework.decorators import action
from rest_framework import viewsets
from rest_framework.generics import ListAPIView
from rest_framework.permissions import IsAuthenticated, IsAdminUser
from django.db import transaction
from django.utils import timezone

import logging
logger = logging.getLogger(__name__)


class GroomingRegistrationView(APIView):
    permission_classes = [IsAuthenticated]
    serializer_class = GroomingRegistrationSerializer

    def post(self, request):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        user = self.request.user
        user_id = user.profile.id
        request.data._mutable = True
        seller_address = Address.objects.get(user=user)
        request.data['user'] = user_id
        request.data['address'] = seller_address.id
        token = Token.objects.filter(key=api_key).first()
        if token and token.key != api_key:
            return Response({'error': 'Invalid API key'}, status=status.HTTP_401_UNAUTHORIZED)
        serializer = GroomingRegistrationSerializer(data=request.data)
        request.data._mutable = False
        if serializer.is_valid():
            groomer = serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
    
    def put(self, request, pk=None):
        try:
            groomer = GroomingRegistration.objects.get(pk=pk)
        except GroomingRegistration.DoesNotExist:
            return Response({'error': 'Groomer not found'}, status=status.HTTP_404_NOT_FOUND)

        serializer = GroomingRegistrationSerializer(groomer, data=request.data)
        if serializer.is_valid():
            groomer = serializer.save()
            return Response(serializer.data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def get(self, request, pk=None):
        try:
            groomer = GroomingRegistration.objects.get(pk=pk)
        except GroomingRegistration.DoesNotExist:
            return Response({'error': 'Groomer not found'}, status=status.HTTP_404_NOT_FOUND)
        if groomer:
            serializer = GroomingRegistrationSerializer(groomer)
            return Response(serializer.data, status=status.HTTP_200_OK)
        else:
            return Response({'error': 'Groomer not found'}, status=status.HTTP_404_NOT_FOUND)
        

class GroomerListView(ListAPIView):
    serializer_class = GroomerSerializer
    queryset = Groomer.objects.all()


class GroomerViewSet(viewsets.ModelViewSet):
    queryset = Groomer.objects.all()
    serializer_class = GroomerSerializer
    permission_classes = [IsAuthenticated]

    @action(detail=True, methods=['post'])
    @transaction.atomic
    def is_verified(self, request, pk=None):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        if not api_key:
            return Response({"error": "Authorization token is required"}, status=status.HTTP_401_UNAUTHORIZED)
        token = Token.objects.filter(key=api_key).first()

        if not token.user.is_superuser:
            return Response({"error": "Authorization failed"}, status=status.HTTP_401_UNAUTHORIZED)
        try:
            groomer = GroomingRegistration.objects.get(user_id=pk)
        except GroomingRegistration.DoesNotExist:
            return Response({"error": "Groomer not found"}, status=status.HTTP_404_NOT_FOUND)
        if groomer.isVerified:
            return Response({"message": "Groomer is already verified"}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            profile = Profile.objects.get(id=pk)
        except Profile.DoesNotExist:
            return Response({"error": "Profile not found for this user"}, status=status.HTTP_404_NOT_FOUND)
        
        # Update the Groomer verification status
        groomer.isVerified = True
        groomer.save()

        # Create a new Groomer instance
        groomer_data = {
            "name": groomer.name,
            "is_available": True,
            "profile": pk
        }
        groomer_serializer = self.get_serializer(data=groomer_data)
        if groomer_serializer.is_valid():
            groomer = groomer_serializer.save()
            return Response({
                "message": "Dog Groomer verified and groomer instance created successfully",
                "groomer": groomer_serializer.data
            }, status=status.HTTP_201_CREATED)
        else:
            return Response(groomer_serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class GroomingProductsViewSet(viewsets.ModelViewSet):
    queryset = GroomingProducts.objects.all()
    serializer_class = GroomingProductSerializer
    permission_classes = [IsAuthenticated, IsAdminUser]

class GroomingOrderViewSet(viewsets.ModelViewSet):
    queryset = GroomingOrder.objects.all()
    serializer_class = GroomingOrderSerializer
    permission_classes = [IsAuthenticated]

    @transaction.atomic
    def create(self, request, *args, **kwargs):
        user = self.request.user
        request.data['customer_id'] = user.profile.id
        if not request.data['homeService'] or request.data['homeService'] == True:
            customer_address = Address.objects.get(user=user)
            request.data['address'] = customer_address.id
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        
        # Set the customer to the current user's profile
        serializer.validated_data['customer'] = request.user.profile
        # If product_id is provided, calculate total_price
        product_id = request.data.get('product_id')
        if product_id:
            try:
                product = GroomingProducts.objects.get(id=product_id)
                serializer.validated_data['total_price'] = product.price
            except GroomingProducts.DoesNotExist:
                return Response({"error": "Invalid product_id"}, status=status.HTTP_400_BAD_REQUEST)

        self.perform_create(serializer)
        headers = self.get_success_headers(serializer.data)
        return Response(serializer.data, status=status.HTTP_201_CREATED, headers=headers)

    def perform_create(self, serializer):
        booking_time = serializer.validated_data['scheduledDate']
        if not self.is_valid_booking_time(booking_time):
            raise serializers.ValidationError(
                "Booking time must be within the next 3 days.")

        serializer.save()
    
    def is_valid_booking_time(self, booking_time):
        now = timezone.now()
        next_day_midnight = (now + timezone.timedelta(days=1)
                             ).replace(hour=0, minute=0, second=0, microsecond=0)
        max_booking_time = next_day_midnight + timezone.timedelta(days=3)
        return next_day_midnight <= booking_time <= max_booking_time

    def list(self, request, *args, **kwargs):
        # Filter orders for the current user
        queryset = self.queryset.filter(customer=request.user.profile)
        serializer = self.get_serializer(queryset, many=True)
        return Response(serializer.data)

    def retrieve(self, request, *args, **kwargs):
        instance = self.get_object()
        # Check if the order belongs to the current user
        if instance.customer != request.user.profile:
            return Response({"error": "Not authorized to view this order"}, status=status.HTTP_403_FORBIDDEN)
        serializer = self.get_serializer(instance)
        return Response(serializer.data)

    def update(self, request, *args, **kwargs):
        partial = kwargs.pop('partial', False)
        instance = self.get_object()
        # Check if the order belongs to the current user
        if instance.customer != request.user.profile:
            return Response({"error": "Not authorized to update this order"}, status=status.HTTP_403_FORBIDDEN)
        serializer = self.get_serializer(instance, data=request.data, partial=partial)
        serializer.is_valid(raise_exception=True)
        self.perform_update(serializer)
        return Response(serializer.data)

    def destroy(self, request, *args, **kwargs):
        instance = self.get_object()
        # Check if the order belongs to the current user
        if instance.customer != request.user.profile:
            return Response({"error": "Not authorized to delete this order"}, status=status.HTTP_403_FORBIDDEN)
        self.perform_destroy(instance)
        return Response(status=status.HTTP_204_NO_CONTENT)