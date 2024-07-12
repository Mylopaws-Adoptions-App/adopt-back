from django.urls import path
from .views import assign_drivers, reset_driver_availability
urlpatterns = [
  path('assigndriver/', assign_drivers, name='assigndriver'),
  path('reset_driver_availability/', reset_driver_availability, name='reset_driver_availability')
] 