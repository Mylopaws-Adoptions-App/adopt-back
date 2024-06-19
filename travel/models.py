from django.db import models

class IntraCityTravelDriver(models.Model):
    VEHICLE_TYPE_CHOICES = [
        ('SUV', 'SUV'),
        ('Hatchback', 'Hatchback'),
    ]
    name = models.CharField(max_length=100)
    aadharCard = models.ImageField(upload_to='uploads/', null=False)
    vehicleRegistration = models.ImageField(upload_to='uploads/', null=False)
    driverLicense = models.ImageField(upload_to='uploads/', null=False)
    vehicleType = models.CharField(max_length=10, choices=VEHICLE_TYPE_CHOICES)
    vehicleName = models.CharField(max_length=100, blank=True)
    vehicleColor = models.CharField(max_length=100)
    vehicleNumber = models.CharField(max_length=100)
    driverNotifToken = models.CharField(max_length=100)
    isVerified = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    def __str__(self):
        return self.name


class VehicleImage(models.Model):
    driver = models.ForeignKey(IntraCityTravelDriver, related_name='vehicle_images', on_delete=models.CASCADE)
    image = models.ImageField(upload_to='uploads/', null=True, blank=True)
