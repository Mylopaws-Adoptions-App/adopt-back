from django.db import models
from django.contrib.auth import get_user_model


# Create your models here.
class UserImage(models.Model):
    created_at = models.DateTimeField(auto_now_add=True)
    image = models.ImageField(upload_to=f'uploads/', null=True)

class Profile(models.Model):
    user = models.OneToOneField(get_user_model(), on_delete=models.CASCADE, related_name='profile')
    job = models.CharField(max_length=50, blank=True, null=True, choices=[("Owner", "Owner"), ("Rescuer", "Rescuer")])
    created_at = models.DateTimeField(auto_now_add=True)
    age = models.IntegerField(null=True, blank=True)
    name = models.CharField(max_length=50, null=True)
    email = models.EmailField(max_length=254, null=True)
    extra_data = models.JSONField(null=True, blank=True)
    photo = models.ManyToManyField(UserImage, related_name='profile_photo')
    # phone_number = models.CharField(max_length=50, blank=True, null=True)

    def __str__(self):
        return self.user.username