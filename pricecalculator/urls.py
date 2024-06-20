from django.urls import path
from rest_framework.routers import SimpleRouter
from .views import RideViewSet

router = SimpleRouter()
router.register(r'rides', RideViewSet, basename='ride')

urlpatterns = router.urls

urlpatterns += [
    path('rides/<int:pk>/calculate_price/', RideViewSet.as_view({'post': 'calculate_price'}), name='calculate-price')
]