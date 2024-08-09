from .models import DogWalkerRegistration, Walker, Walk, Availability
from user.models import Address, Profile
from django.utils import timezone
from .serializers import DogWalkerRegistrationSerializer, WalkerSerializer, WalkSerializer
from rest_framework import serializers
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework.authtoken.models import Token
from rest_framework import status, viewsets
from rest_framework.decorators import action
from django.db import transaction
from django.views.decorators.csrf import csrf_exempt
from rest_framework.decorators import api_view
from .utils import reset_walker_availability, reset_walker_coords
from .cron import assign_walkers_cron
import logging
logger = logging.getLogger(__name__)


class DogWalkerRegistrationView(APIView):
    permission_classes = [IsAuthenticated]
    serializer_class = DogWalkerRegistrationSerializer

    def post(self, request):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        user_id = self.request.user.profile.id
        request.data._mutable = True
        request.data['user'] = user_id
        token = Token.objects.filter(key=api_key).first()
        if token and token.key != api_key:
            return Response({'error': 'Invalid API key'}, status=status.HTTP_401_UNAUTHORIZED)
        serializer = DogWalkerRegistrationSerializer(data=request.data)
        request.data._mutable = False
        if serializer.is_valid():
            walker = serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def put(self, request, pk=None):
        try:
            walker = DogWalkerRegistration.objects.get(pk=pk)
        except DogWalkerRegistration.DoesNotExist:
            return Response({'error': 'Walker not found'}, status=status.HTTP_404_NOT_FOUND)

        serializer = DogWalkerRegistrationSerializer(walker, data=request.data)
        if serializer.is_valid():
            walker = serializer.save()
            return Response(serializer.data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def get(self, request, pk=None):
        try:
            walker = DogWalkerRegistration.objects.get(pk=pk)
        except DogWalkerRegistration.DoesNotExist:
            return Response({'error': 'Walker not found'}, status=status.HTTP_404_NOT_FOUND)
        if walker:
            serializer = DogWalkerRegistrationSerializer(walker)
            return Response(serializer.data, status=status.HTTP_200_OK)
        else:
            return Response({'error': 'Walker not found'}, status=status.HTTP_404_NOT_FOUND)


class WalkViewSet(viewsets.ModelViewSet):
    queryset = Walk.objects.all()
    serializer_class = WalkSerializer
    permission_classes = [IsAuthenticated]
    @transaction.atomic
    def create(self, request):
        try:
            api_key = request.headers.get('Authorization')
            api_key = api_key[6:]
            user = self.request.user
            token = Token.objects.filter(key=api_key).first()
            if api_key != token.key:
                return Response({"message": "Access denied"}, status=status.HTTP_401_UNAUTHORIZED)
            request.data['customer_id'] = self.request.user.profile.id
            customer_address = Address.objects.get(user=user)
            pricePerWalk = 200
            duration = request.data.get('duration', 1)
            totalPrice = pricePerWalk * duration
            walk_data = request.data.copy()
            walk_data['total_price'] = totalPrice
            walk_data['pickupAddress'] = customer_address.id
            serializer = self.get_serializer(data=walk_data)
            serializer.is_valid(raise_exception=True)
            self.perform_create(serializer)
            headers = self.get_success_headers(serializer.data)
            return Response(serializer.data, status=status.HTTP_201_CREATED, headers=headers)
        except serializers.ValidationError as e:
            return Response(e.detail, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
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
    
    @action(detail=False, methods=['get'])
    def get_customer_walks(self, request):
        customer = self.request.user
        if not customer:
            return Response({"error": "Customer is required"}, status=status.HTTP_400_BAD_REQUEST)
        print(customer)
        walks = Walk.objects.filter(
            customer_id=customer.profile.id).order_by('startDate')
        print(walks)
        serializer = self.get_serializer(walks, many=True)
        return Response({"walks": serializer.data}, status=status.HTTP_200_OK)

    @action(detail=False, methods=['get'])
    def get_walker_walks(self, request):
        walker_id = self.request.user
        if not walker_id:
            return Response({"error": "walker_id is required"}, status=status.HTTP_400_BAD_REQUEST)

        walks = Walk.objects.filter(
            walker_id=walker_id.profile.id).order_by('startDate')
        serializer = self.get_serializer(walks, many=True)
        return Response({"walks": serializer.data}, status=status.HTTP_200_OK)


class WalkerViewSet(viewsets.ModelViewSet):
    queryset = Walker.objects.all()
    serializer_class = WalkerSerializer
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
            dog_walker = DogWalkerRegistration.objects.get(user_id=pk)
        except DogWalkerRegistration.DoesNotExist:
            return Response({"error": "Dog walker not found"}, status=status.HTTP_404_NOT_FOUND)
        if dog_walker.isVerified:
            return Response({"message": "Dog walker is already verified"}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            profile = Profile.objects.get(id=pk)
        except Profile.DoesNotExist:
            return Response({"error": "Profile not found for this user"}, status=status.HTTP_404_NOT_FOUND)
        
        # Update the dog walker's verification status
        dog_walker.isVerified = True
        dog_walker.save()

        # Create a new Walker instance
        walker_data = {
            "name": dog_walker.name,
            "currlat": dog_walker.homelat,
            "currlon": dog_walker.homelon,
            "is_available": True,
            "profile": pk
        }
        walker_serializer = self.get_serializer(data=walker_data)
        if walker_serializer.is_valid():
            walker = walker_serializer.save()
            return Response({
                "message": "Dog walker verified and Walker instance created successfully",
                "walker": walker_serializer.data
            }, status=status.HTTP_201_CREATED)
        else:
            return Response(walker_serializer.errors, status=status.HTTP_400_BAD_REQUEST)


@csrf_exempt
@api_view(['POST'])
@transaction.atomic
def assign_walkers(request):
    user = request.user
    if not user.is_superuser:
        return Response({"error": "Only superusers can access this endpoint"}, status=status.HTTP_403_FORBIDDEN)
    try:
        assign_walkers_cron()
        return Response({"message": "Walker assignments completed successfully"}, status=status.HTTP_200_OK)
    except Exception as e:
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
        
@csrf_exempt
@api_view(['POST'])
def reset_availability(request):
    try:
        reset_walker_availability()
        return Response({"message": "Walker availability reset successfully."}, status=status.HTTP_200_OK)
    except Exception as e:
        return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)


@csrf_exempt
@transaction.atomic
@api_view(['POST'])
def update_walker_availability(request):
    try:
        walker_id = request.user.profile.id
        availability = request.data.get('availability')
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        token = Token.objects.filter(key=api_key).first()
        if token.key != api_key:
            return Response({"error": "Invalid API key"}, status=status.HTTP_401_UNAUTHORIZED)
        if not all([walker_id, availability]):
            return Response({"error": "Missing required parameters"}, status=status.HTTP_400_BAD_REQUEST)
        walker_availability, created = Availability.objects.get_or_create(
            walker_id=walker_id,
            defaults={'availability': availability,
                      'default_availability': availability
                      }
        )
        if not created:
            walker_availability.availability = availability
            walker_availability.default_availability = availability
            walker_availability.save()

        return Response({'message': 'Walker availability updated successfully'},
                        status=status.HTTP_200_OK)
    except Exception as e:
        return Response({'error': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
    

@csrf_exempt
@api_view(['GET'])
def get_walker_availability(request):
    user = request.user
    if not user.is_staff:
        return Response({"error": "Unauthorized"}, status=status.HTTP_401_UNAUTHORIZED)
    availability = Availability.objects.get(walker_id=user.profile.id)
    return Response({'availability': availability.default_availability}, status=status.HTTP_200_OK)


@csrf_exempt
@transaction.atomic
@api_view(['POST'])
def reset_coords(request):
    try:
        reset_walker_coords()
        return Response(data={
            'message': "Walker coordinates reset successfully"}, status=status.HTTP_200_OK)
    except Exception as e:
        logger.error(f"Error resetting driver coordinates: {str(e)}")
        return Response(data={
            'error': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)