from __future__ import unicode_literals

from django.conf import settings
from django.contrib.auth import get_user_model
from django.db import models

COUPON_TYPES = (
    ('percent', 'percent'),
    ('value', 'value'),
)

try:
    # In case they specified something else in their settings file, which is quite common.
    user = settings.AUTH_USER_MODEL
except AttributeError:
    # get_user_model isn't working at this point in loading.
    from django.contrib.auth.models import User as user


class Coupon(models.Model):
    user = models.ForeignKey(user, on_delete=models.CASCADE, related_name='user_coupon')
    code = models.CharField(max_length=64)
    discount_value = models.DecimalField(default=0.0, max_digits=5, decimal_places=2)
    redeemed_status = models.BooleanField(default=False)
    description = models.TextField(blank=True, null=True)
    created = models.DateTimeField(auto_now_add=True)
    updated = models.DateTimeField(auto_now=True)

    def __str__(self):
       return self.code

# class ClaimedCoupon(models.Model):
#     """
#     These are the instances of claimed coupons, each is an individual usage of a coupon by someone in the system.
#     """
#
#     redeemed = models.DateTimeField(auto_now_add=True)
#
#     # Every claimed coupon should point back to a Coupon in the system.
#     coupon = models.ForeignKey('Coupon', on_delete=models.CASCADE, related_name='user_claimed_coupon')
#     user = models.ForeignKey(user, on_delete=models.CASCADE, related_name='user_claimed_coupon')
#     redeemed_status = models.BooleanField(default=False)
#
#     def __str__(self):
#         return self.coupon