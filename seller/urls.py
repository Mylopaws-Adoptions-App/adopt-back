from .views import VehicleViewSet
from django.urls import path
from . import views
from django.conf.urls.static import static
from django.conf import settings
from .views import SignUpView

vehicle_list = VehicleViewSet.as_view({
    'get': 'list',
    'post': 'create'
})

vehicle_detail = VehicleViewSet.as_view({
    'get': 'retrieve',
    'put': 'update',
    'patch': 'partial_update',
    'delete': 'destroy'
})

update_location = VehicleViewSet.as_view({
    'post': 'update_location'
})

urlpatterns = [
    path('signup/', SignUpView.as_view(), name='seller_signup'),
    path("signin/", views.user_login, name='seller_signin'),
    path('vehicles/', vehicle_list, name='vehicle-list'),
    path('vehicles/<int:pk>/', vehicle_detail, name='vehicle-detail'),
    path('vehicles/<int:pk>/update_location/',
         update_location, name='update-location'),
    path('category/', views.CategoryListView.as_view(), name='category-list'),
]

urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
