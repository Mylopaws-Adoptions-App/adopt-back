from django.db import models
import uuid
from django.forms import ValidationError
from django.contrib.auth import get_user_model

User = get_user_model()
# Create your models here.


class Chatroom(models.Model):
    static_id = models.UUIDField(
        max_length=48, unique=True, default=uuid.uuid4, editable=False)
    users = models.ManyToManyField(User, related_name='chatrooms')
    created_at = models.DateTimeField(auto_now_add=True)

    def save(self, *args, **kwargs):
        if self.pk and self.profiles.count() != 2:
            raise ValidationError('Chatroom must have 2 participants')
        super().save(*args, **kwargs)

    class Meta:
        ordering = ['-created_at']

class Message(models.Model):
    static_id = models.UUIDField(
        max_length=48, unique=True, default=uuid.uuid4, editable=False)
    created_at = models.DateTimeField(auto_now_add=True)
    text = models.TextField(null=True, blank=True)
    image = models.ImageField(null=True, blank=True)
    user = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name="messages")
    chatroom = models.ForeignKey(
        Chatroom, on_delete=models.CASCADE, related_name='messages')
    read = models.BooleanField(default=False)

    class Meta:
        ordering = ['-created_at']
