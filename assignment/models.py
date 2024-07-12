from django.db import models
from django.contrib.postgres.fields import ArrayField
from vehicleTrack.models import Driver
class DriverAvailability(models.Model):
    driver = models.ForeignKey(Driver, on_delete=models.CASCADE)
    availability = ArrayField(
        models.BooleanField(),
        size=24,
        default=list([True] * 24)
    )
    date = models.DateField()

    class Meta:
        unique_together = ('driver', 'date')

    def __str__(self):
        return f"Availability for {self.driver.name} on {self.date}"