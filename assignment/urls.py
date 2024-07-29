from django.urls import path
from .views import assign_drivers, reset_availability, update_driver_availability, get_driver_availability, reset_driver_coords
urlpatterns = [
  path('assigndriver/', assign_drivers, name='assigndriver'),
  path('reset_driver_availability/', reset_availability, name='reset_driver_availability'),
  path('update_availability/', update_driver_availability, name='update_availability'),
  path('get_availability/', get_driver_availability, name='get_availability'),
  path('reset_coords/', reset_driver_coords, name='reset_coords'),
] 