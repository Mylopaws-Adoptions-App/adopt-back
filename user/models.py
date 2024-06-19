from django.db import models
from django.contrib.auth import get_user_model
from django.core.validators import RegexValidator

from django.contrib.auth.models import User

is_seller = models.BooleanField('Seller', default=False).contribute_to_class(User, 'is_seller')
is_admin_seller = models.BooleanField('Seller', default=False).contribute_to_class(User, 'is_admin_seller')

class Category(models.Model):
    name = models.CharField(max_length=255)

    def __str__(self):
        return self.name

class Subcategory(models.Model):
    name = models.CharField(max_length=255)
    category = models.ForeignKey(Category, related_name='subcategories', on_delete=models.CASCADE)

    def __str__(self):
        return self.name

class ActiveProfileManager(models.Manager):

    def get_queryset(self):
        return super().get_queryset().filter(is_deleted=False)


class DeletedProfileManager(models.Manager):

    def get_queryset(self):
        return super().get_queryset().filter(is_deleted=True)


# Create your models here.
class UserImage(models.Model):
    created_at = models.DateTimeField(auto_now_add=True)
    image = models.ImageField(upload_to=f'uploads/', null=True)


class Profile(models.Model):
    objects = ActiveProfileManager()
    user = models.OneToOneField(get_user_model(), on_delete=models.CASCADE, related_name='profile')
    job = models.CharField(max_length=50, blank=True, null=True,
                           choices=[("Owner", "Owner"), ("Rescuer", "Rescuer"), ("Existing", "Existing")])
    created_at = models.DateTimeField(auto_now_add=True)
    name = models.CharField(null=True, blank=True, max_length=50)
    email = models.CharField(null=True, blank=True, max_length=100)
    age = models.IntegerField(null=True, blank=True)
    reg_token = models.CharField(max_length=260, blank=True, null=True)
    data = models.JSONField(null=True, blank=True)
    photo = models.ManyToManyField(UserImage, related_name='profile_photo')
    hide = models.BooleanField(default=False)
    is_deleted = models.BooleanField(default=False)
    bio = models.CharField(max_length=500, blank=True, null=True)
    categories = models.ManyToManyField(Category, related_name='profiles', blank=True)
    subcategories = models.ManyToManyField(Subcategory, related_name='profiles', blank=True)

    # phone_number = models.CharField(max_length=50, blank=True, null=True)

    def __str__(self):
        return self.user.username


class DeletedProfile(Profile):
    objects = DeletedProfileManager()

    class Meta:
        proxy = True
        verbose_name = 'Deleted Profile'
        verbose_name_plural = 'Deleted Profiles'


class Swipes(models.Model):
    profile = models.OneToOneField(Profile, on_delete=models.CASCADE, related_name='swipes')
    others = models.ManyToManyField(Profile, blank=True, related_name="swipes_others")

    def __str__(self):
        return self.profile.user.username


class Address(models.Model):
    user = models.ForeignKey(get_user_model(), on_delete=models.CASCADE, related_name='addresses')
    fullname = models.CharField("Full name", max_length=100)
    house_no = models.CharField("House/Flat/Block No.", max_length=100)
    address1 = models.CharField("Address line 1", max_length=200)
    address2 = models.CharField("Address line 2", max_length=200, blank=True, null=True)
    zip_code = models.CharField("ZIP", max_length=12)
    phone_regex = RegexValidator(regex=r'^[0-9]{10}$',
                                message="Phone number must be entered in the format: '9999999999'. Up to 10 digits allowed.")
    mobile_no = models.CharField("Mobile No", max_length=10, validators=[phone_regex])
    city = models.CharField("City", max_length=50)
    state = models.CharField("State", max_length=50)
    country = models.CharField("Country", max_length=50)
    address_type = models.CharField(max_length=1, default='1', help_text="1:Home, 2:Work, 3:Other")

    # latitude = models.CharField("Latitude", max_length=50, blank=True, null=True)
    # longitude = models.CharField("Longitude", max_length=50, blank=True, null=True)

    def __str__(self):
        return self.fullname

class PhoneVerification(models.Model):
    seller = models.ForeignKey(get_user_model(), on_delete=models.CASCADE, related_name='user_verification')
    token = models.IntegerField(blank=False)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return str(self.token)

