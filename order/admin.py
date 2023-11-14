from django.contrib import admin
from .models import DeliveryCost, Order, OrderAddress, OrderItem
from django.urls import path, include

class DeliveryCostAdmin(admin.ModelAdmin):
    #list_display = ('delivery_cost', 'description',)
    readonly_fields = ('delivery_cost', 'description',)

    def has_add_permission(self, request):
        return False

    def has_delete_permission(self, request, obj=None):
        return False


class OrderItemInline(admin.TabularInline):
    model = OrderItem
    readonly_fields = ("product", "product_price", "quantity", "order_amount",)
    exclude = ["seller", "user"]
    extra = 0
    can_delete = False

    def has_add_permission(self, request, obj=None):
        return False

    def has_change_permission(self, request, obj=None):
        return False

    # def has_delete_permission(self, request, obj=None):
    #     return False

    class Media:
        css = {
            'all': ('admin/css/custom_admin.css',)  # Include extra css
        }


class OrderAdmin(admin.ModelAdmin):
    list_display = ('order_id', 'user', 'payable_amount', 'ordered_date', 'order_status',)
    readonly_fields = (
        'order_id', 'patym_order_uid', 'user', 'payment_status', 'payable_amount', 'ordered_date', 'mrp_total',
        'delivery_cost', 'discount_coupon_amount', 'coupon', 'shipping_address', 'full_shipping_address')

    search_fields = ('patym_order_uid', 'order_id')

    inlines = [OrderItemInline]

    def full_shipping_address(self, obj):
        order_add_obj = OrderAddress.objects.get(order=obj.id)
        # print(order_add_obj)
        # return str(order_address_object.fullname)

        if order_add_obj.address_type == 1:
            address_type = 'Home'
        elif order_add_obj.address_type == 2:
            address_type = 'Work'
        else:
            address_type = 'Other'

        return "{} \n {}  {}  {} {} \n {}, {}, {}\n Mobile - {} \n Address type - {}".format(order_add_obj.fullname,
                                                                                             order_add_obj.house_no,
                                                                                             order_add_obj.address1,
                                                                                             order_add_obj.address2,
                                                                                             order_add_obj.zip_code,
                                                                                             order_add_obj.city,
                                                                                             order_add_obj.state,
                                                                                             order_add_obj.country,
                                                                                             order_add_obj.mobile_no,
                                                                                             address_type)

    def has_add_permission(self, request):
        return False

    # def has_delete_permission(self, request, obj=None):
    #     return False


    def get_readonly_fields(self, request, obj=None):
        if not request.user.is_superuser and "seller" not in self.readonly_fields:
            return self.readonly_fields + ("seller",)
        # if obj:
        #     print(obj)
        #     # when editing an object
        #     return ['mrp_total']

        return self.readonly_fields

    def get_queryset(self, request):
        order = super(OrderAdmin, self).get_queryset(request)
        if request.user.is_superuser:
            return order
        else:
            return order.filter(seller=request.user).distinct()


# Register your models here.
admin.site.register(DeliveryCost, DeliveryCostAdmin)
admin.site.register(Order, OrderAdmin)
