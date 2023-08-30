from django.db import models
from django.contrib.auth import get_user_model
from marketplace.models import Product
from user.models import Address
from coupons.models import Coupon
# from payments.models import PaymentTransaction
import uuid
from django.core.validators import RegexValidator

User = get_user_model()

order_state_list = [
    ('pending', 'Pending'),
    ('confirmed', 'Confirmed'),
    ('processing', 'Processing'),
    ('dispatched', 'Dispatched'),
    ('delivered', 'Delivered'),
    ('cancelled', 'Cancelled'),
    ('return_in_progress', 'Return In Progress'),
    ('return_completed,', 'Return Completed'),
    ('refunded', 'Refunded'),
]

class Order(models.Model):
    order_id = models.CharField(max_length=20, unique=True)
    patym_order_uid = models.CharField(max_length=100)
    # order_id = models.UUIDField(max_length=16, unique=True, default=uuid.uuid4, editable=False)
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='user_order')
    seller = models.ForeignKey(User, on_delete=models.CASCADE, related_name="seller_product_ids")
    mrp_total = models.DecimalField(max_digits=6, decimal_places=2)
    delivery_cost = models.DecimalField(max_digits=6, decimal_places=2)
    discount_coupon_amount = models.DecimalField(max_digits=6, decimal_places=2)
    payable_amount = models.DecimalField(max_digits=6, decimal_places=2)
    order_status = models.CharField(max_length=50, choices=order_state_list, default="pending")
    ordered_date = models.DateTimeField(auto_now_add=True)
    # ordered = models.BooleanField(default=False)
    shipping_address = models.ForeignKey(
        Address, related_name='shipping_address', on_delete=models.SET_NULL, blank=True, null=True)
    payment_status = models.CharField("Payment Status", max_length=50,
                                      choices=[('Pending', 'Pending'),
                                               ('Verified', 'Verified'),
                                               ('Failed', 'Failed')],
                                      default="pending")
    coupon = models.ForeignKey(
        Coupon, on_delete=models.SET_NULL, blank=True, null=True)
    # being_delivered = models.BooleanField(default=False)
    # received = models.BooleanField(default=False)
    # refund_requested = models.BooleanField(default=False)
    # refund_granted = models.BooleanField(default=False)

    def __str__(self):
        return self.order_id


class OrderAddress(models.Model):
    # order_id = models.CharField("Order id", max_length=20)
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='order_addresses')
    user = models.ForeignKey(get_user_model(), on_delete=models.CASCADE, related_name='order_user_addresses')
    fullname = models.CharField("Full name", max_length=100)
    house_no = models.CharField("House/Flat/Block No.", max_length=100)
    address1 = models.CharField("Address line 1", max_length=200)
    address2 = models.CharField("Address line 2", max_length=200, blank=True, null=True)
    zip_code = models.CharField("ZIP", max_length=12)
    phone_regex = RegexValidator(regex=r'^[0-9]{10}$',
                                 message="Phone number must be entered in the format: '9999999999'. Up to 10 digits allowed.")
    mobile_no = models.CharField("Mobile No", max_length=10, validators=[phone_regex])
    city = models.CharField("City", max_length=50)
    state = models.CharField("State", max_length=50)
    country = models.CharField("Country", max_length=50)
    address_type = models.CharField(max_length=1, default='1', help_text="1:Home, 2:Work, 3:Other")

    # latitude = models.CharField("Latitude", max_length=50, blank=True, null=True)
    # longitude = models.CharField("Longitude", max_length=50, blank=True, null=True)

    def __str__(self):
        return self.fullname


# Create your models here.
class OrderItem(models.Model):
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='order_details', blank=True, null=True)
    product = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='product_item')
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='user_item')
    seller = models.ForeignKey(User, on_delete=models.CASCADE, related_name='seller_product_item', null=True,
                               blank=True)
    product_price = models.DecimalField(max_digits=6, decimal_places=2, default=0)
    quantity = models.IntegerField()
    order_amount = models.DecimalField(max_digits=6, decimal_places=2, default=0)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    # def __str__(self):
    #     return self.id

    # class Meta:
    #     unique_together = ('product', 'user', 'order',)

class DeliveryCost(models.Model):
    # status = models.CharField(max_length=7,
    #                           choices=(('Active', 'active'), ('Passive', 'passive')),
    #                           default="passive",
    #                           null=False)
    delivery_cost = models.DecimalField(max_digits=10, decimal_places=2, null=False)
    description = models.TextField(blank=True, null=True)
    # cost_per_product = models.DecimalField(max_digits=10, decimal_places=2, null=False)
    # fixed_cost = models.DecimalField(max_digits=10, decimal_places=2, null=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"{self.delivery_cost}"

        # return "{} - {} - {} - {}".format(self.delivery_cost,
        #                                             self.description,
        #                                             self.created_at,
        #                                             self.updated_at)
