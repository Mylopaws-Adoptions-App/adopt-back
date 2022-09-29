from django.db import models
from django.contrib.auth import get_user_model
from django.contrib.postgres.fields import ArrayField
# Create your models here.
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
    age = models.IntegerField()
    rescued_at = models.DateTimeField(auto_now_add=True)
    bought_at = models.DateTimeField(null=True, blank=True)
    rescuer = models.ForeignKey(User, on_delete=models.CASCADE, related_name='rescued_pets')
    owner = models.ForeignKey(User, on_delete=models.CASCADE, related_name='adopted_pets', null=True, blank=True)
    pet_type = models.ForeignKey(PetType, on_delete=models.CASCADE)
    breed = models.CharField(max_length=50, null=True, blank=True)
    description = models.CharField(max_length=500)
    photo = models.ManyToManyField(PetImage, related_name='pet_photo')
    video = models.FileField(upload_to='videos/', null=True, blank=True)
    is_vacc = models.BooleanField(default=False)
    is_dewormed = models.BooleanField(default=False)
    extra_data = models.JSONField(null=True, blank=True)
    is_deleted = models.BooleanField(default=False)
