from .views import verifyOTP, sendOTP, resendOTP
from django.urls import path
urlpatterns = [
  path('verifyOtp/', verifyOTP, name='verifyOTP'),
  path('sendOTP/', sendOTP, name='sendOTP'),
  path('resendOTP/', resendOTP, name='resendOTP'),
]