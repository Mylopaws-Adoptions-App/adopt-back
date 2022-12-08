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
    name = models.CharField(null=True, blank=True, max_length=50)
    reg_token = models.CharField(max_length=260, blank=True, null=True)
    data = models.JSONField(null=True, blank=True)
    photo = models.ManyToManyField(UserImage, related_name='profile_photo')
    # phone_number = models.CharField(max_length=50, blank=True, null=True)

    def __str__(self):
        return self.user.username


class Swipes(models.Model):
    profile = models.OneToOneField(Profile, on_delete=models.CASCADE, related_name='swipes')
    others = models.ManyToManyField(Profile, blank=True, related_name="swipes_others")

    def __str__(self):
        return self.profile.user.username