from django.conf import settings
from django.utils import timezone
from rest_framework import viewsets, status
from rest_framework import serializers
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
import requests
from rest_framework.authtoken.models import Token
from .models import Ride
from .serializers import RideSerializer


class RideViewSet(viewsets.ModelViewSet):
    queryset = Ride.objects.all()
    serializer_class = RideSerializer
    permission_classes = [IsAuthenticated]

    def create(self, request, *args, **kwargs):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        token = Token.objects.filter(key=api_key).first()
        if api_key != token.key:
            return Response({"message": "Access denied"}, status=status.HTTP_401_UNAUTHORIZED)
        price_response = self.calculate_price(request)

        # Add the calculated price and distance to the request data
        request.data['customer_id'] = self.request.user.profile.id
        request.data['total_price'] = price_response.data['total_price']
        request.data['total_distance'] = price_response.data['total_distance']
        request.data['rideStatus'] = 'Prescheduled'
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        self.perform_create(serializer)
        headers = self.get_success_headers(serializer.data)
        return Response(serializer.data, status=status.HTTP_201_CREATED, headers=headers)

    def perform_create(self, serializer):
        booking_time = serializer.validated_data['booking_time']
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

    @action(detail=False, methods=['post'])
    def calculate_price(self, request):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        token = Token.objects.filter(key=api_key).first()
        if api_key != token.key:
            return Response(status=status.HTTP_401_UNAUTHORIZED)
        stops_data = request.data.get('stops', [])
        car_type = request.data.get('carType', 'hatchback')
        round_trip = request.data.get('roundTrip', False)

        # Calculate total distance and waiting time
        total_distance = 0
        total_waiting_time = 0
        print("stops_data", stops_data)
        for i in range(len(stops_data) - 1):
            origin = stops_data[i]
            destination = stops_data[i + 1]
            distance = self.get_distance(
                origin['latitude'], origin['longitude'],
                destination['latitude'], destination['longitude']
            )
            total_distance += distance
            total_waiting_time += origin.get('waiting_time', 0)

        total_waiting_time += stops_data[-1].get('waiting_time', 0)
        total_price = self.compute_total_price(
            total_distance, total_waiting_time, car_type, round_trip
        )
        if round_trip is True:
            last_stop = stops_data[-1]
            first_stop = stops_data[0]
            return_distance = self.get_distance(
                last_stop['latitude'], last_stop['longitude'],
                first_stop['latitude'], first_stop['longitude']
            )
            print("return_distance: ", return_distance)
            total_distance += return_distance

        return Response(data={
            'total_distance': total_distance,
            'total_price': total_price
        }, status=status.HTTP_200_OK)

    @action(detail=True, methods=['post'])
    def change_ride_status(self, request, pk=None):
        ride = self.get_object()
        user = self.request.user
        if not user.is_staff:
            return Response({"error": "User not authenticated"}, status=status.HTTP_401_UNAUTHORIZED)
        if not user:
            return Response({"error": "User is required"}, status=status.HTTP_400_BAD_REQUEST)
        action = request.data.get('action')

        if action not in ['start', 'end', 'cancel']:
            return Response({"error": "Invalid action. Must be confirm, start, end or cancel"},
                            status=status.HTTP_400_BAD_REQUEST)
                    

        if action == 'start':
            if ride.rideStatus != 'Scheduled' and ride.initialPaymentStatus != 'Completed':
                return Response({"error": "This ride is not in a Scheduled state or initial booking amount has not been paid."},
                                status=status.HTTP_400_BAD_REQUEST)
            ride.rideStatus = 'Ongoing'
            ride.save()
            return Response({"message": "This ride is now in an ongoing state"}, status=status.HTTP_200_OK)

        elif action == 'end':
            if ride.rideStatus != 'Ongoing':
                return Response({"error": "This ride is not Ongoing."},
                                status=status.HTTP_400_BAD_REQUEST)
            ride.rideStatus = 'Completed'
            ride.save()
            return Response({"message": "This ride has been completed", "Payment": ride.pendingPayment}, status=status.HTTP_200_OK)

        elif action == 'cancel':
            if ride.rideStatus in ['Completed', 'Cancelled']:
                return Response({"error": "This ride cannot be cancelled."},
                                status=status.HTTP_400_BAD_REQUEST)
            ride.rideStatus = 'Cancelled'
            ride.save()
            return Response({"message": "This ride has been cancelled"}, status=status.HTTP_200_OK)

    @action(detail=False, methods=['get'])
    def get_customer_rides(self, request):
        customer = self.request.user
        if not customer:
            return Response({"error": "Customer is required"}, status=status.HTTP_400_BAD_REQUEST)

        rides = Ride.objects.filter(
            customer_id=customer.profile.id).order_by('booking_time')
        serializer = self.get_serializer(rides, many=True)
        return Response({"Rides": serializer.data}, status=status.HTTP_200_OK)

    @action(detail=False, methods=['get'])
    def get_driver_rides(self, request):
        driver_id = self.request.user
        if not driver_id:
            return Response({"error": "driver_id is required"}, status=status.HTTP_400_BAD_REQUEST)

        rides = Ride.objects.filter(
            driver_id=driver_id.profile.id).order_by('booking_time')
        serializer = self.get_serializer(rides, many=True)
        return Response({"Rides": serializer.data}, status=status.HTTP_200_OK)

    @action(detail=False, methods=['get'])
    def get_tomorrow_rides(self, request):
        user = self.request.user
        if not user:
            return Response({'message': 'User is required'}, status=status.HTTP_400_BAD_REQUEST)
        if user.is_superuser:
            tomorrow = timezone.now() + timezone.timedelta(days=1)
            rides = Ride.objects.filter(
                booking_time__date=tomorrow).order_by('booking_time')
            serializer = self.get_serializer(rides, many=True)
            return Response({"Rides": serializer.data}, status=status.HTTP_200_OK)
        return Response({'message': 'Authorization failed'}, status=status.HTTP_400_BAD_REQUEST)

    def get_distance(self, lat1, lon1, lat2, lon2):
        api_key = settings.GOOGLE_MAPS_API_KEY
        url = f'https://maps.googleapis.com/maps/api/distancematrix/json?units=metric&origins={lat1},{lon1}&destinations={lat2},{lon2}&key={api_key}'
        response = requests.get(url)
        data = response.json()
        distance = data['rows'][0]['elements'][0]['distance']['value'] / 1000
        return distance

    def compute_total_price(self, one_way_distance, waiting_time, car_type, round_trip):
        if one_way_distance % 5 != 0:
            one_way_distance = ((one_way_distance // 5) + 1) * 5
        waiting_time_fare = 100
        cost_per_km = 50

        total_price = (one_way_distance * cost_per_km)
        if car_type == 'suv':
            total_price = total_price * 1.3
        if round_trip:
            total_price = total_price * 1.3
        total_price = total_price + (waiting_time * waiting_time_fare)
        return total_price
