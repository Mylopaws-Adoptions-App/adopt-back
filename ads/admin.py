from django.contrib import admin
from django.utils.html import format_html
from .models import Ads


# Register your models here.

class AdsAdmin(admin.ModelAdmin):

    def image_tag(self, obj):
        return format_html('<img src="{}" width="150" height="150" />'.format(obj.image.url))

    image_tag.short_description = 'Image'

    list_display = ['image_tag', ]


admin.site.register(Ads, AdsAdmin)
