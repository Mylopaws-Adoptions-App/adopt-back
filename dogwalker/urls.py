from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import DogWalkerRegistrationView, WalkerViewSet, WalkViewSet,\
    reset_availability, update_walker_availability, get_walker_availability, assign_walkers, reset_coords

router = DefaultRouter()
router.register(r'walkers', WalkerViewSet, basename='walker')
router.register(r'walks', WalkViewSet, basename='walk')

urlpatterns = [
    path('', include(router.urls)),
    path('dog-walker-registration/', DogWalkerRegistrationView.as_view(),name='dog-walker-registration'),
    path('dog-walker-registration/<int:pk>/', DogWalkerRegistrationView.as_view(), name='dog-walker-registration-detail'),    
    path('dogwalkers/<int:pk>/is_verified/', WalkerViewSet.as_view({'post': 'is_verified'}), name='walker-is-verified'),
    path('dogwalk/get_customer_walks/', WalkViewSet.as_view({'get': 'get_customer_walks'}), name='get-customer-walks'),
    path('dogwalk/get_walker_walks/', WalkViewSet.as_view({'get': 'get_walker_walks'}), name='get-walker-walks'),
    path('reset_walker_availability/', reset_availability, name='reset_walker_availability'),
    path('update_availability/', update_walker_availability, name='update_availability'),
    path('get_availability/', get_walker_availability, name='get_availability'),
    path('assignwalker/', assign_walkers, name='assignwalker'),
    path('reset_coords/', reset_coords, name='reset_coords'),
]
