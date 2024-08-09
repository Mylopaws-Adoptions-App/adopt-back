from django.db import models
from user.models import Profile, Address
from django.contrib.postgres.fields import ArrayField
from order.models import Order
from django.core.exceptions import ValidationError
import os
# Create your models here.


def validate_file_extension(value):
    ext = os.path.splitext(value.name)[1]
    valid_extensions = ['.pdf', '.jpg', '.png']
    if not ext.lower() in valid_extensions:
        raise ValidationError(
            'Unsupported file extension. Use PDF, JPG, or PNG.')


class DogWalkerRegistration(models.Model):
    user = models.OneToOneField(
        Profile, on_delete=models.CASCADE, primary_key=True)
    name = models.CharField(max_length=100)
    pincode = models.CharField(max_length=6, null=True, blank=True)
    address = models.CharField(blank=True, max_length=400, null=True)
    homelat = models.FloatField(null=True, blank=True)
    homelon = models.FloatField(null=True, blank=True)
    mobileNumber = models.CharField(max_length=15, default=9999999999)
    aadharCard = models.FileField(
        upload_to='uploads/', null=False, validators=[validate_file_extension])
    walkerNotifToken = models.CharField(max_length=100)
    isVerified = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"{self.name} and {self.user_id}"


class Walker(models.Model):
    name = models.CharField(max_length=100)
    profile = models.OneToOneField(
        Profile, on_delete=models.CASCADE, primary_key=True)
    created_at = models.DateTimeField(auto_now_add=True)
    is_available = models.BooleanField(default=True)
    currlat = models.FloatField(null=True, blank=True)
    currlon = models.FloatField(null=True, blank=True)

    def __str__(self):
        return f"{self.name} and {self.profile_id}"

class Walk(models.Model):
    WALK_STATUS = [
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

    order = models.ForeignKey(
        Order, on_delete=models.CASCADE, null=True, blank=True)
    customer = models.ForeignKey(Profile, on_delete=models.CASCADE)
    walker = models.ForeignKey(
        Walker, on_delete=models.CASCADE, null=True, blank=True)
    pickupAddress = models.ForeignKey(Address, on_delete=models.CASCADE, null=True, blank=True)
    pickupLat = models.FloatField()
    pickupLon = models.FloatField()
    duration = models.IntegerField(default=1)
    total_price = models.FloatField(null=True, blank=True)
    scheduledDate = models.DateTimeField(null=True, blank=True)
    pendingPayment = models.FloatField(null=True, blank=True)
    walkStatus = models.CharField(max_length=20, choices=WALK_STATUS, default='Prescheduled')
    paymentStatus = models.CharField(max_length=20, choices=PAYMENT_STATUS, default='Pending')
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f'Walk {self.id} by {self.customer.user.username}'
    
class Availability(models.Model):
    walker = models.ForeignKey(Walker, on_delete=models.CASCADE)
    availability = ArrayField(
        models.BooleanField(),
        size=24,
        default=list([True] * 24)
    )
    default_availability = ArrayField(
        models.BooleanField(), size=24, default=list([True] * 24))

    def __str__(self):
        return f"Availability for {self.driver.name}"
