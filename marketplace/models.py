from django.db import models
import uuid
from user.models import Profile
from django.contrib.contenttypes.fields import GenericForeignKey
from django.contrib.contenttypes.models import ContentType
from django.template.defaultfilters import slugify
from django.contrib.auth import get_user_model
User = get_user_model()

ORDER_STATUS = [
    ("Pending", "Pending"),
    ("Ongoing", "Ongoing"),
    ("Completed", "Completed"),
]


# Create your models here.
class Category(models.Model):
    name = models.CharField(max_length=50)
    description = models.TextField()
    parent = models.ForeignKey("self", related_name='cat_subcat', on_delete=models.CASCADE, null=True, blank=True)
    category_img = models.FileField(upload_to='category/')
    # is_service = models.BooleanField()

    # def __str__(self):
    #     return self.name
    def __str__(self):
        full_path = [self.name]
        k = self.parent
        while k is not None:
            full_path.append(k.name)
            k = k.parent
        return ' -> '.join(full_path[::-1])

class Brand(models.Model):
    name = models.CharField(max_length=50)
    is_deleted = models.BooleanField(choices=((True, 'YES'), (False, 'NO')), default=False)

    def __str__(self):
        return self.name

class WeightUnit(models.Model):
    name = models.CharField(max_length=50)

    def __str__(self):
        return self.name

class Product(models.Model):
    name = models.CharField(max_length=100)
    description = models.TextField()
    category = models.ForeignKey(Category, on_delete=models.CASCADE, related_name='product_category')
    # subcategory = models.ForeignKey(Category, on_delete=models.CASCADE, related_name='product_subcategory')
    price = models.DecimalField(max_digits=6, decimal_places=2)
    quantity = models.IntegerField()
    weight = models.FloatField()
    weight_unit = models.ForeignKey(WeightUnit, on_delete=models.CASCADE, related_name='weight_unit')
    static_id = models.UUIDField(max_length=48, unique=True, default=uuid.uuid4, editable=False)
    product_type = models.BooleanField(choices=((True, 'VEG'), (False, 'NON VEG')))
    brand = models.ForeignKey(Brand, blank=True, on_delete=models.CASCADE, related_name='brand_product')
    product_img = models.FileField(upload_to='productsList/')
    is_deleted = models.BooleanField(default=False)
    seller = models.ForeignKey(User, on_delete=models.CASCADE, related_name='seller_product')
    # class Meta:
    #     abstract = True

    def __str__(self):
        return self.name


class ProductImages(models.Model):
    product = models.ForeignKey(Product, default=None, on_delete=models.CASCADE, related_name='product_images',)
    image = models.FileField(upload_to='products/')

    def __str__(self):
        return self.image.url

'''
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

class Order(models.Model):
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
'''
