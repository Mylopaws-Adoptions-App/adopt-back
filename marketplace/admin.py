from django.contrib import admin
from .models import Category, Brand, Product, WeightUnit, ProductImages
from django import forms

from django.contrib.auth import get_user_model

User = get_user_model()


# Register your models here.
# from django.apps import apps

# models = apps.get_models()
# print(models)
# for model in models:
#     admin.site.register(model)
class BrandAdmin(admin.ModelAdmin):
    list_display = ('name', 'is_deleted',)

    # def has_add_permission(self, request):
    #     return False
    def has_delete_permission(self, request, obj=None):
        return False


admin.site.register(Brand, BrandAdmin)


class CategoryAdmin(admin.ModelAdmin):
    # list_display = ('name', 'is_deleted',)

    # def has_add_permission(self, request):
    #     return False
    def has_delete_permission(self, request, obj=None):
        return False


admin.site.register(Category, CategoryAdmin)
# admin.site.register(ProductsType)
admin.site.register(WeightUnit)


class ProductImagesAdmin(admin.StackedInline):
    model = ProductImages


@admin.register(Product)
class ProductAdmin(admin.ModelAdmin):
    inlines = [ProductImagesAdmin]

    list_display = ['name', 'category', 'price', 'brand', 'is_deleted']

    def has_delete_permission(self, request, obj=None):
        return False

    def get_form(self, request, obj=None, **kwargs):
        self.exclude = []
        print("hello--------->")
        print(request.user.is_superuser)
        if not request.user.is_superuser:
            self.exclude.append('seller')

        return super(ProductAdmin, self).get_form(request, obj, **kwargs)

    def render_change_form(self, request, context, *args, **kwargs):
        if request.user.is_superuser:
            context['adminform'].form.fields['seller'].queryset = User.objects.filter(is_seller=True)

        context['adminform'].form.fields['brand'].queryset = Brand.objects.filter(is_deleted=False)
        return super(ProductAdmin, self).render_change_form(request, context, *args, **kwargs)

    def get_queryset(self, request):
        product = super(ProductAdmin, self).get_queryset(request)
        if request.user.is_superuser:
            if "seller" not in self.list_display:
                self.list_display.insert(4, 'seller')
            return product
        else:
            self.list_display.insert(4, 'quantity')
            return product.filter(seller=request.user)

    def save_model(self, request, obj, form, change):
        if not request.user.is_superuser:
            obj.seller = request.user

        obj.save()

    class Meta:
        model = Product
