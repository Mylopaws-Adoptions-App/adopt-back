from django.urls import path
from .views import VehicleViewSet, DriverViewSet

vehicle_list = VehicleViewSet.as_view({
    'get': 'list',
    'post': 'create'
})

driver_list = DriverViewSet.as_view({
    'get': 'list',
    'post': 'create'
})

vehicle_detail = VehicleViewSet.as_view({
    'get': 'retrieve',
    'put': 'update',
    'patch': 'partial_update',
    'delete': 'destroy'
})

urlpatterns = [
    path('vehicles/', vehicle_list, name='vehicle-list'),
    path('vehicles/<int:pk>/', vehicle_detail, name='vehicle-detail'),
    path('vehicles/<int:pk>/is_verified/',
         VehicleViewSet.as_view({'post': 'is_verified'}), name='vehicle-is-verified'),
    path('drivers/', driver_list, name='driver-list'),
]
