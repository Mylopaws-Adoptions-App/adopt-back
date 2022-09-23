"""
ASGI config for adopt project.

It exposes the ASGI callable as a module-level variable named ``application``.

For more information on this file, see
https://docs.djangoproject.com/en/4.0/howto/deployment/asgi/
"""

from chat.middleware import TokenAuthMiddleware
from chat.routing import websocket_urlpatterns
from channels.routing import ProtocolTypeRouter, URLRouter
from channels.auth import AuthMiddlewareStack
from channels.security.websocket import AllowedHostsOriginValidator, OriginValidator
from django.core.asgi import get_asgi_application
import django
import os
import sys
# sys.path.append("../")
# os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'adopt.settings')
# django.setup()
# settings.configure()


# django_asgi_app = get_asgi_application()

application = ProtocolTypeRouter({
    # "http": django_asgi_app,
    "websocket": AllowedHostsOriginValidator(TokenAuthMiddleware(
        URLRouter(
            websocket_urlpatterns
        )
    )),
})
