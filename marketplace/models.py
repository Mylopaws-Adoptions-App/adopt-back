from django.db import models
import uuid
from user.models import Profile
from django.contrib.contenttypes.fields import GenericForeignKey
from django.contrib.contenttypes.models import ContentType

ORDER_STATUS = [
    ("Pending", "Pending"),
    ("Ongoing", "Ongoing"),
    ("Completed", "Completed"),
]

# Create your models here.
class Category(models.Model):
    name = models.CharField(max_length=50)
    description = models.TextField()
    is_service = models.BooleanField()

    def __str__(self):
        return self.name

class Tag(models.Model):
    name = models.CharField(max_length=50)


class Item(models.Model):
    name = models.CharField(max_length=50)
    description = models.TextField()
    category = models.ForeignKey(Category, on_delete=models.CASCADE)
    price = models.DecimalField(max_digits=6, decimal_places=2)
    quantity = models.IntegerField()
    static_id = models.UUIDField(max_length=48, unique=True, default=uuid.uuid4, editable=False)
    is_deleted = models.BooleanField(default=False)
    tags = models.ManyToManyField(Tag, blank=True)

    class Meta:
        abstract = True



class Consumable(Item):
    pass

    def save(self, *args, **kwargs):
        while(True):
            if not Service.objects.filter(static_id=self.static_id).exists():
                break
            self.static_id = uuid.uuid4()
        super().save(*args, **kwargs)


class Service(Item):
    doctor_name = models.CharField(max_length=50)
    doctor_specialty = models.CharField(max_length=50)

    def save(self, *args, **kwargs):
        while(True):
            if not Consumable.objects.filter(static_id=self.static_id).exists():
                break
            self.static_id = uuid.uuid4()
        super().save(*args, **kwargs)

    
class Order(models.Models):
    user = models.ForeignKey(Profile, on_delete=models.CASCADE)
    content_type = models.ForeignKey(ContentType, on_delete=models.CASCADE)
    object_id = models.PositiveIntegerField()
    item = GenericForeignKey('content_type', 'object_id')
    quantity = models.IntegerField()
    status = models.CharField(
        max_length=50, choices=ORDER_STATUS, default="Pending")
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"{self.user} - {self.item.name}"

    class Meta:
        ordering = ['-created_at']
        indexes = [
            models.Index(fields=["content_type", "object_id"]),
        ]
