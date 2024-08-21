from django.db import models
from user.models import Profile, Address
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


class GroomingRegistration(models.Model):
    user = models.OneToOneField(
        Profile, on_delete=models.CASCADE, primary_key=True)
    name = models.CharField(max_length=100)
    pincode = models.CharField(max_length=6, null=True, blank=True)
    address = models.ForeignKey(
        Address, on_delete=models.CASCADE, blank=True, null=True)
    homelat = models.FloatField(null=True, blank=True)
    homelon = models.FloatField(null=True, blank=True)
    mobileNumber = models.CharField(max_length=15, default=9999999999)
    aadharCard = models.FileField(
        upload_to='uploads/', null=False, validators=[validate_file_extension])
    groomerNotifToken = models.CharField(max_length=100)
    GSTNumber = models.CharField(max_length=20, null=True, blank=True)
    isVerified = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"{self.name} and {self.user_id}"
    

class Groomer(models.Model):
    name = models.CharField(max_length=100)
    profile = models.OneToOneField(
        Profile, on_delete=models.CASCADE, primary_key=True)
    created_at = models.DateTimeField(auto_now_add=True)
    is_available = models.BooleanField(default=True)


class GroomingProducts(models.Model):
    name = models.CharField(max_length=200)
    dogSize = models.CharField(max_length=100)
    price = models.FloatField()
    description = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)


class GroomingOrder(models.Model):
    PAYMENT_STATUS = [
        ('Pending', 'Pending'),
        ('Completed', 'Completed'),
        ('Failed', 'Failed'),
    ]
    address = models.ForeignKey(Address, on_delete=models.CASCADE, null=True, blank=True)
    homeService = models.BooleanField(default=True)
    order = models.ForeignKey(
        Order, on_delete=models.CASCADE, null=True, blank=True)
    product = models.ForeignKey(GroomingProducts, on_delete=models.CASCADE, null=True)
    customer = models.ForeignKey(Profile, on_delete=models.CASCADE)
    groomer = models.ForeignKey(
        Groomer, on_delete=models.CASCADE, null=True, blank=True)
    total_price = models.FloatField(null=True, blank=True)
    scheduledDate = models.DateTimeField(null=True, blank=True)
    pendingPayment = models.FloatField(null=True, blank=True)
    paymentStatus = models.CharField(max_length=20, choices=PAYMENT_STATUS, default='Pending')
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f'Walk {self.id} by {self.customer.user.username}'
    
