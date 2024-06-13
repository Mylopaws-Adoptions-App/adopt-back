from django.urls import re_path
from . import consumers

websocket_urlpatterns = [
    re_path(r'ws/track/(?P<vehicle_id>\w+)/$', consumers.CustomerTrackingConsumer.as_asgi()),
]
