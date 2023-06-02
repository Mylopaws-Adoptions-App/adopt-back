from django.contrib import admin
from .models import Pet, Report, PetType, PetImage, OwnerSwipe
# Register your models here.
admin.site.register(Pet)
admin.site.register(PetImage)
admin.site.register(PetType)
admin.site.register(Report)
admin.site.register(OwnerSwipe)