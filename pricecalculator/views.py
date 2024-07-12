from django.conf import settings
from django.shortcuts import get_object_or_404
from django.utils import timezone
from rest_framework import viewsets, status
from rest_framework import serializers
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
import requests
from rest_framework.authtoken.models import Token
from .models import Ride, Stop
from .serializers import RideSerializer, StopSerializer


class RideViewSet(viewsets.ModelViewSet):
    queryset = Ride.objects.all()
    serializer_class = RideSerializer
    permission_classes = [IsAuthenticated]

    def create(self, request, *args, **kwargs):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        customer_id = request.data.get('customer_id')
        token = Token.objects.filter(user_id=customer_id).first()
        if api_key != token.key:
            return Response(status=status.HTTP_401_UNAUTHORIZED)
        price_response = self.calculate_price(request)

        # Add the calculated price and distance to the request data
        request.data['total_price'] = price_response.data['total_price']
        request.data['total_distance'] = price_response.data['total_distance']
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
        stops_data = request.data.get('stops', [])
        car_type = request.data.get('carType', 'hatchback')
        round_trip = request.data.get('roundTrip', False)

        # Calculate total distance and waiting time
        total_distance = 0
        total_waiting_time = 0

        for i in range(len(stops_data) - 1):
            origin = stops_data[i]
            destination = stops_data[i + 1]
            distance = self.get_distance(
                origin['latitude'], origin['longitude'],
                destination['latitude'], destination['longitude']
            )
            total_distance += distance
            total_waiting_time += origin.get('waiting_time', 0)

        # Calculate price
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
            total_distance += return_distance

        return Response(data={
            'total_distance': total_distance,
            'total_price': total_price
        }, status=status.HTTP_200_OK)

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
