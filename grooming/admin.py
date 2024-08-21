from django.contrib import admin
from .models import Groomer, GroomingOrder, GroomingRegistration, GroomingProducts
# Register your models here.
admin.site.register(Groomer)
admin.site.register(GroomingOrder)
admin.site.register(GroomingRegistration)
admin.site.register(GroomingProducts)

