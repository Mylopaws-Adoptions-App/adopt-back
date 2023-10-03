from django.urls import path
from . import views
from django.conf.urls.static import static
from django.conf import settings

from .views import SignUpView

app_name = "seller"

urlpatterns = [
    path('signup/', SignUpView.as_view(), name='seller_signup'),
    path("signin/", views.user_login, name='seller_signin'),
]

urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
