from django.db import models
from django.contrib.auth.models import User
from vehicleTrack.models import Driver
from user.models import Profile
from order.models import Order

class Stop(models.Model):
    address = models.CharField(max_length=255)
    latitude = models.FloatField()
    longitude = models.FloatField()
    waiting_time = models.IntegerField(default=0)

    # def __str__(self):
    #     return f'Stop {self.id} for Ride {self.ride.id}'

class Ride(models.Model):
    RIDE_STATUS = [
        ('Prescheduled', 'Prescheduled'),
        ('Scheduled', 'Scheduled'),
        ('Ongoing', 'Ongoing'),
        ('Completed', 'Completed'),
        ('Cancelled', 'Cancelled'),
    ]

    PAYMENT_STATUS = [
        ('Pending', 'Pending'),
        ('Completed', 'Completed'),
        ('Failed', 'Failed'),
    ]
    customer = models.ForeignKey(Profile, on_delete=models.CASCADE)
    driver = models.ForeignKey(Driver, on_delete=models.CASCADE, null=True, blank=True)
    stops = models.ManyToManyField(Stop)
    total_distance = models.FloatField(null=True, blank=True)
    total_price = models.FloatField(null=True, blank=True)
    pendingPayment = models.FloatField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    carType = models.CharField(max_length=100, default='hatchback')
    rideStatus = models.CharField(max_length=20, choices=RIDE_STATUS, default='Prescheduled')
    paymentStatus = models.CharField(max_length=20, choices=PAYMENT_STATUS, default='Pending')
    initialPaymentStatus = models.CharField(max_length=20, choices=PAYMENT_STATUS, default='Pending')
    roundTrip = models.BooleanField(default=False)
    booking_time = models.DateTimeField()
    order = models.ForeignKey(Order, on_delete=models.CASCADE, null=True, blank=True)
    def __str__(self):
        return f'Ride {self.id} by {self.customer.user.username}'


