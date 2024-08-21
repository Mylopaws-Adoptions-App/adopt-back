from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import (
    GroomingRegistrationView,
    GroomerListView,
    GroomerViewSet,
    GroomingProductsViewSet,
    GroomingOrderViewSet
)

router = DefaultRouter()
router.register(r'groomers', GroomerViewSet, basename='groomer')
router.register(r'grooming-products', GroomingProductsViewSet, basename='grooming-product')
router.register(r'grooming-orders', GroomingOrderViewSet, basename='grooming-order')

urlpatterns = [
    path('', include(router.urls)),
    path('grooming-registration/', GroomingRegistrationView.as_view(), name='grooming-registration'),
    path('grooming-registration/<int:pk>/', GroomingRegistrationView.as_view(), name='grooming-registration-detail'),
    path('groomer-list/', GroomerListView.as_view(), name='groomer-list'),
    path('<int:pk>/is_verified/', GroomerViewSet.as_view({'post': 'is_verified'}), name='groomer-verify'),
]
