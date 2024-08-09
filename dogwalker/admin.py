from django.contrib import admin
from .models import Walker, Walk, DogWalkerRegistration
# Register your models here.
admin.site.register(DogWalkerRegistration)
admin.site.register(Walker)
admin.site.register(Walk)