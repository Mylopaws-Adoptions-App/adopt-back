from django.contrib import admin
from .models import Chatroom, Message
# Register your models here.
admin.site.register(Message)
@admin.register(Chatroom)
class ItemAdmin(admin.ModelAdmin):
    readonly_fields=('static_id',)