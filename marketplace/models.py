from django.db import models

# Create your models here.
class Category(models.Model):
    name = models.CharField(max_length=50)
    description = models.TextField()
    is_service = models.BooleanField()

    def __str__(self):
        return self.name

class Item(models.Model):
    name = models.CharField(max_length=50)
    description = models.TextField()
    category = models.ForeignKey(Category, on_delete=models.CASCADE)
    price = models.DecimalField(max_digits=6, decimal_places=2)
    quantity = models.IntegerField()



class Consumable(Item):
    pass

class Service(Item):
    doctor_name = models.CharField(max_length=50)
    doctor_specialty = models.CharField(max_length=50)
    
    
