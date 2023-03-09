import uuid
from django.contrib.auth import get_user_model
from django.db import models
from order.models import Order

User = get_user_model()

TRANSACTION_STATUS_CHOICES = [
    ("PENDING", "PENDING"),
    ("TXN_SUCCESS", "TXN_SUCCESS"),
    ("TXN_FALIURE", "TXN_FALIURE"),
]


class PaymentTransaction(models.Model):
    static_id = models.UUIDField(default=uuid.uuid4, editable=False, unique=True)
    user = models.ForeignKey(User, on_delete=models.SET_NULL, related_name='user_payment', blank=True, null=True)
    made_on = models.DateTimeField(auto_now_add=True)
    checksum = models.CharField(max_length=1000)
    payment_status = models.CharField(max_length=50, choices=TRANSACTION_STATUS_CHOICES, default="pending")
    txnId = models.CharField(max_length=100)
    patym_order_uid = models.CharField(max_length=100)
    txnAmount = models.DecimalField(max_digits=6, decimal_places=2)
    txnDate = models.CharField(max_length=100)
    # patym_response = models.TextField()
    bankTxnId = models.CharField(max_length=100)
    txnType = models.CharField(max_length=100)
    gatewayName = models.CharField(max_length=100)
    bankName = models.CharField(max_length=100)
    mid = models.CharField(max_length=100)
    paymentMode = models.CharField(max_length=100)
    # refundAmt = models.DecimalField(max_digits=6, decimal_places=2, blank=True, null=True)


    def __str__(self):
        return self.txnId

    def save(self, *args, **kwargs):
        # if self.order_id is None and self.user and self.id:
        #     self.order_id = self.made_on.strftime('PAY2ME%Y%m%dODR') + str(self.id)
        return super().save(*args, **kwargs)

# class Transaction(models.Model):
#     profile = models.ForeignKey(
#         Profile, related_name="transactions", on_delete=models.CASCADE
#     )
#     static_id = models.UUIDField(default=uuid.uuid4, editable=False, unique=True)
#     made_on = models.DateTimeField(auto_now_add=True)
#     amount = models.IntegerField()
#     token = models.CharField(max_length=100, null=True, blank=True)
#     order_id = models.CharField(max_length=100, null=True, blank=True)
#     checksum = models.CharField(max_length=1000, null=True, blank=True)
#     status = models.CharField(
#         max_length=11, choices=TRANSACTION_STATUS_CHOICES, default="Pending"
#     )
#
#
#     def save(self, *args, **kwargs):
#         return super().save(*args, **kwargs)
