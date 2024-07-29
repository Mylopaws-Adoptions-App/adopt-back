from django.db import models
import os
from django.core.exceptions import ValidationError
from user.models import Profile

def validate_file_extension(value):
    ext = os.path.splitext(value.name)[1]
    valid_extensions = ['.pdf', '.jpg', '.png']
    if not ext.lower() in valid_extensions:
        raise ValidationError('Unsupported file extension. Use PDF, JPG, or PNG.')

class IntraCityTravelDriver(models.Model):
    VEHICLE_TYPE_CHOICES = [
        ('SUV', 'SUV'),
        ('Hatchback', 'Hatchback'),
    ]
    name = models.CharField(max_length=100)
    homelat = models.FloatField(blank=True, null=True)
    homelon = models.FloatField(blank=True, null=True)
    mobileNumber = models.CharField(max_length=15, default=9999999999)
    user_id = models.OneToOneField(Profile, on_delete=models.CASCADE, primary_key=True)
    aadharCard = models.ImageField(upload_to='uploads/', null=False, validators=[validate_file_extension])
    vehicleRegistration = models.ImageField(upload_to='uploads/', null=False, validators=[validate_file_extension])
    driverLicense = models.ImageField(upload_to='uploads/', null=False, validators=[validate_file_extension])
    vehicleType = models.CharField(max_length=10, choices=VEHICLE_TYPE_CHOICES)
    vehicleName = models.CharField(max_length=100, blank=True)
    vehicleColor = models.CharField(max_length=100)
    vehicleNumber = models.CharField(max_length=100)
    driverNotifToken = models.CharField(max_length=100)
    isVerified = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    def __str__(self):
        return f"{self.name} and {self.user_id.id}"


class VehicleImage(models.Model):
    driver = models.ForeignKey(IntraCityTravelDriver, related_name='vehicle_images', on_delete=models.CASCADE)
    image = models.ImageField(upload_to='uploads/', null=True, blank=True)
