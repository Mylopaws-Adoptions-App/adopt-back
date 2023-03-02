from django.contrib import admin
from .models import Coupon

class CouponAdmin(admin.ModelAdmin):
    list_display = ('code', 'user', 'discount_value', 'redeemed_status')


# Register your models here.
admin.site.register(Coupon, CouponAdmin)
