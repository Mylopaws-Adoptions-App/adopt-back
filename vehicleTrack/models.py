from django.db import models
from user.models import Profile

class Vehicle(models.Model):
    name = models.CharField(max_length=100)
    latitude = models.FloatField(blank=True, null=True)
    longitude = models.FloatField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now=True)
    updated_at = models.DateTimeField(auto_now_add=True)
    carType = models.CharField(max_length=100, default='hatchback')
    def __str__(self):
        return f"{self.name} and {self.id}"

class Driver(models.Model):
    name = models.CharField(max_length=255)
    profile = models.OneToOneField(Profile, on_delete=models.CASCADE, primary_key=True)
    vehicle = models.OneToOneField(Vehicle, on_delete=models.CASCADE)
    is_available = models.BooleanField(default=True)

    def __str__(self):
        return f"{self.name} and {self.profile_id}"
