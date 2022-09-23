from django.db import models
from django.contrib.auth import get_user_model
# Create your models here.
User = get_user_model()

class PetType(models.Model):
    name = models.CharField(max_length=50)

    def __str__(self):
        return self.name

class Pet(models.Model):
    name = models.CharField(max_length=50)
    age = models.IntegerField()
    image = models.ImageField(upload_to='images/', null=True, blank=True)
    rescued_at = models.DateTimeField(auto_now_add=True)
    bought_at = models.DateTimeField(null=True, blank=True)
    rescuer = models.ForeignKey(User, on_delete=models.CASCADE, related_name='rescued_pets')
    owner = models.ForeignKey(User, on_delete=models.CASCADE, related_name='adopted_pets', null=True, blank=True)
    pet_type = models.ForeignKey(PetType, on_delete=models.CASCADE)
    breed = models.CharField(max_length=50)
    description = models.CharField(max_length=500)
    is_deleted = models.BooleanField(default=False)