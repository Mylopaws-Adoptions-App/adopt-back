from django.contrib import admin
from .models import Coupon
from django.contrib.auth import get_user_model

User = get_user_model()


class CouponAdmin(admin.ModelAdmin):
    list_display = ('code', 'user', 'discount_value', 'redeemed_status')

    def render_change_form(self, request, context, *args, **kwargs):
        context['adminform'].form.fields['user'].queryset = User.objects.filter(is_seller=False, is_staff=False)
        return super(CouponAdmin, self).render_change_form(request, context, *args, **kwargs)


# Register your models here.
admin.site.register(Coupon, CouponAdmin)
