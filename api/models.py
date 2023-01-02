from django.db import models
from django.contrib.auth import get_user_model
from django.contrib.postgres.fields import ArrayField
# Create your models here.
from user.models import Profile
User = get_user_model()

class PetType(models.Model):
    name = models.CharField(max_length=50)

    def __str__(self):
        return self.name

class PetImage(models.Model):
    created_at = models.DateTimeField(auto_now_add=True)
    image = models.ImageField(upload_to=f'uploads/', null=True)
    # is_deleted = models.BooleanField(default=False)

class Pet(models.Model):
    name = models.CharField(max_length=50)
    rescued_at = models.DateTimeField(auto_now_add=True)
    pet_type = models.ForeignKey(PetType, related_name='pets', on_delete=models.CASCADE, null=True)
    bought_at = models.DateTimeField(null=True, blank=True)
    rescuer = models.ForeignKey(User, on_delete=models.CASCADE, related_name='rescued_pets')
    owner = models.ForeignKey(User, on_delete=models.CASCADE, related_name='adopted_pets', null=True, blank=True)
    photo = models.ManyToManyField(PetImage, related_name='pet_photo')
    video = models.FileField(upload_to='videos/', null=True, blank=True)
    data = models.JSONField(null=True, blank=True)
    adopted = models.BooleanField(default=False)
    is_deleted = models.BooleanField(default=False)
    swipes = models.ManyToManyField(Profile, blank=True, related_name="pet_swipes")


class Report(models.Model):
    reported_by = models.ForeignKey(User, on_delete=models.CASCADE, related_name='reported_by')
    reported = models.ForeignKey(User, on_delete=models.CASCADE, related_name='reported')
    reason = models.CharField(max_length=100)
    is_deleted = models.BooleanField(default=False)


class OwnerSwipe(models.Model):
    pet = models.ForeignKey(Pet, on_delete=models.CASCADE,
                            related_name='owner_swipes')
    owner = models.ForeignKey(Profile, on_delete=models.CASCADE)
    created_at = models.DateTimeField(auto_now_add=True)