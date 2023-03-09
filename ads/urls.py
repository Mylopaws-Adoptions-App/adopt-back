from django.urls import path, include
from .views import *
urlpatterns = [
    path('', ListAdsAPIView.as_view(), name='get_ads'),
]
