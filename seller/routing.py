from django.urls import re_path
from . import consumers

websocket_urlpatterns = [
    re_path(r'ws/seller/(?P<vehicle_id>\w+)/$', consumers.SellerTrackingConsumer.as_asgi()),
]
