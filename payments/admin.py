from django.contrib import admin
from .models import PaymentTransaction


# Register your models here.
class PaymentTransactionAdmin(admin.ModelAdmin):
    readonly_fields = ('static_id', 'user', 'made_on', 'checksum', 'txnId', 'patym_order_uid',
                       'txnAmount', 'txnDate', 'bankTxnId', 'txnType', 'gatewayName', 'bankName',
                       'paymentMode', 'payment_status', 'mid')

    list_display = ('patym_order_uid', 'user', 'txnAmount', 'payment_status')

    def get_readonly_fields(self, request, obj=None):
        return self.readonly_fields

    def has_add_permission(self, request, obj=None):
        return False

    def has_change_permission(self, request, obj=None):
        return False

    def has_delete_permission(self, request, obj=None):
        return False


admin.site.register(PaymentTransaction, PaymentTransactionAdmin)
