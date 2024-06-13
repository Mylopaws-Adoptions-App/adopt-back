"""
ASGI config for adopt project.

It exposes the ASGI callable as a module-level variable named ``application``.

For more information on this file, see
https://docs.djangoproject.com/en/4.0/howto/deployment/asgi/
"""

import django
import os
import sys
sys.path.append("../")
django.setup()
from chat.middleware import TokenAuthMiddleware

from channels.routing import ProtocolTypeRouter, URLRouter
from channels.auth import AuthMiddlewareStack
from channels.security.websocket import AllowedHostsOriginValidator, OriginValidator
from django.core.asgi import get_asgi_application
import vehicleTrack.routing
import seller.routing
import chat.routing


django_asgi_app = get_asgi_application()
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'adopt.settings')
websocket_urlpatterns = [
    *vehicleTrack.routing.websocket_urlpatterns,
    *seller.routing.websocket_urlpatterns,
    *chat.routing.websocket_urlpatterns
]

application = ProtocolTypeRouter({
    "http": django_asgi_app,
    "websocket": AllowedHostsOriginValidator(
        TokenAuthMiddleware(
            AuthMiddlewareStack(
                URLRouter(websocket_urlpatterns)
            )
        )
    ),
})
