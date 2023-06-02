from django.db import models


# Create your models here.
class Ads(models.Model):
    image = models.FileField(upload_to='ads/')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return self.image.url