from django.db import models


class Vehicle(models.Model):
    name = models.CharField(max_length=100)
    latitude = models.FloatField(blank=True, null=True)
    longitude = models.FloatField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now=True)
    updated_at = models.DateTimeField(auto_now_add=True)
    carType = models.CharField(max_length=100, default='hatchback')
    def __str__(self):
        return self.name

class Driver(models.Model):
    name = models.CharField(max_length=255)
    vehicle = models.OneToOneField(Vehicle, on_delete=models.CASCADE)
    is_available = models.BooleanField(default=True)
