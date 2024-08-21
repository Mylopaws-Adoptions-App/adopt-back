from django.urls import path, include
from .views import *

urlpatterns = [

    # Cart item add/update/delete
    path('cart/<int:pk>/', RetrieveUpdateDestroyItemsAPIView.as_view(), name='get_delete_update_cart_item'),
    path('cart/', ListCreateItemsAPIView.as_view(), name='get_post_cart_item'),
    path('createRide/', CreateRideOrderAPIView.as_view(), name='create-ride-order'),
    path('createWalk/', CreateWalkOrderAPIView.as_view(), name='create-walk-order'),
    path('createGroomingOrder/', CreateGroomOrderAPIView.as_view(), name='create-groom-order'),
    path('my-cart-items/', MyCartItemsAPIView.as_view(), name='get_my_cart_items'),
    path('list/', OrderListDetailsAPIView.as_view(), name='get_order_list'),
    path('<int:order_id>/', OrderDetailsAPIView.as_view(), name='get_order_details'),
    path('cancel/<int:order_id>/', OrderCancelAPIView.as_view(), name='cancel_order'),
    path('checkout/', OrderCheckOutAPIView.as_view(), name='checkout_order'),
    path('process/', OrderProcessAPIView.as_view(), name='order_proces'),
    path('sendsms/<int:order_id>/', SendSMSAPIView.as_view(), name='send_sms')

]
