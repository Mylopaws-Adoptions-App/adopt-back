import uuid

from django.db import models

from user.models import Profile

TRANSACTION_STATUS_CHOICES = [
    ("PENDING", "PENDING"),
    ("TXN_SUCCESS", "TXN_SUCCESS"),
    ("TXN_FALIURE", "TXN_FALIURE"),
]


class Transaction(models.Model):
    profile = models.ForeignKey(
        Profile, related_name="transactions", on_delete=models.CASCADE
    )
    static_id = models.UUIDField(default=uuid.uuid4, editable=False, unique=True)
    made_on = models.DateTimeField(auto_now_add=True)
    amount = models.IntegerField()
    token = models.CharField(max_length=100, null=True, blank=True)
    order_id = models.CharField(max_length=100, null=True, blank=True)
    checksum = models.CharField(max_length=1000, null=True, blank=True)
    status = models.CharField(
        max_length=11, choices=TRANSACTION_STATUS_CHOICES, default="Pending"
    )

    def save(self, *args, **kwargs):
        return super().save(*args, **kwargs)