from django.urls import path
from .views import RegisterIntraCityTravelDriverView
urlpatterns = [
  path('registerdriver/', RegisterIntraCityTravelDriverView.as_view(), name='registerdriver'),
  path('driver/<int:pk>/', RegisterIntraCityTravelDriverView.as_view(), name='updatedriver')
]