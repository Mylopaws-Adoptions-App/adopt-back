from django.urls import path
from rest_framework.routers import SimpleRouter
from .views import RideViewSet

router = SimpleRouter()
router.register(r'rides', RideViewSet, basename='ride')

urlpatterns = router.urls

urlpatterns += [
    path('rides/calculate_price/', RideViewSet.as_view({'post': 'calculate_price'}), name='calculate-price'),
    path('rides/<int:pk>/change_status/', RideViewSet.as_view({'post': 'change_ride_status'}), name='change-ride-status'),
    path('rides/get_customer_rides/', RideViewSet.as_view({'get': 'get_customer_rides'}), name='get-customer-rides'),
    path('rides/get_driver_rides/', RideViewSet.as_view({'get': 'get_driver_rides'}), name='get-driver-rides'),
    path('rides/get_tomorrow_rides/', RideViewSet.as_view({'get': 'get_tomorrow_rides'}), name='get-tomorrow-rides')
]