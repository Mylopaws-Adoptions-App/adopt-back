from django.contrib import admin
from .models import DeliveryCost, Order, OrderAddress
from django.urls import path, include

class DeliveryCostAdmin(admin.ModelAdmin):
    list_display = ('delivery_cost', 'description', )

    def has_add_permission(self, request):
        return False

    def has_delete_permission(self, request, obj=None):
        return False

class OrderAdmin(admin.ModelAdmin):
    list_display = ('order_id', 'user', 'payable_amount', 'ordered_date', 'order_status',)
    readonly_fields = ('order_id', 'patym_order_uid', 'user', 'payable_amount', 'ordered_date', 'mrp_total','delivery_cost','discount_coupon_amount',
                       'coupon','shipping_address','get_order_address_fullname')

    def get_order_address_fullname(self, obj):
         subject_object = OrderAddress.objects.get(id=obj.order_id)
         return str(subject_object.classes_category.category_title)

    def has_add_permission(self, request):
        return False

    # def has_delete_permission(self, request, obj=None):
    #     return False

    def get_readonly_fields(self, request, obj=None):
        # if obj:
        #     print(obj)
        #     # when editing an object
        #     return ['mrp_total']
        return self.readonly_fields

    # def get_urls(self):
    #     from django.urls import path
    #     urls = super().get_urls()
    #     urls += [
    #         path('my_view/', self.admin_view(some_view))
    #     ]
    #     return urls
    # def list_view(self, request):
    #     # questions = Question.objects.filter(topic__icontains = 1)
    #     questions = Order.objects.all()
    #     return render_to_response('admin/question_list.html', {'questions': questions})


    # question_list = staff_member_required(question_list)
    # def get_urls(self):
    #     from django.urls import path
    #     urls = super(OrderAdmin, self).get_urls()
    #     list_urls =  path('', r'^list/$', self.list_view()),
    #     # path('my-cart-items/', MyCartItemsAPIView.as_view(), name='get_my_cart_items'),
    #     # list_urls = patterns('', r'^list/$', self.list_view())
    #
    #     return list_urls + urls

    # def get_urls(self):
    #     from django.urls import path
    #     urls = super(OrderAdmin, self).get_urls()
    #     custom_urls = path(r'desired/path$', self.admin_view(organization_admin.preview), name="preview")
    #     return urls + custom_urls

# Register your models here.
admin.site.register(DeliveryCost, DeliveryCostAdmin)
admin.site.register(Order, OrderAdmin)
