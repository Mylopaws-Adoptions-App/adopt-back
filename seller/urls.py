from django.urls import path
from . import views
from django.conf.urls.static import static
from django.conf import settings

from .views import SignUpView, LogInView

app_name = "seller"



urlpatterns = [
    # path("", views.homepage, name="homepage"),
    # path("", views.register_request, name="register")
    # path('login/', LogInView.as_view(), name='login'),
    # path('log-out/', LogOutView.as_view(), name='logout'),
    #
    path('signup/', SignUpView.as_view(), name='signup'),
    # path('', SignUpView.as_view(), name='signup'),
    # path("", LoginView.as_view(), name="log_in")
    path("login/", views.user_login)

]

urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)