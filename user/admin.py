from django.contrib import admin
from .models import Profile, Swipes, DeletedProfile
# Register your models here.
admin.site.register(Profile)
admin.site.register(Swipes)
admin.site.register(DeletedProfile)