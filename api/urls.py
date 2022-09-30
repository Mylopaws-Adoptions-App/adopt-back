from django.urls import path, include
from .views import *
from user.views import *
from chat.views import *

urlpatterns = [
    path('', include('dj_rest_auth.urls')),
    path('registration/', include('dj_rest_auth.registration.urls')),
    path('rest-auth/google/', GoogleLogin.as_view(), name='google_login'),
    path('profile/', UpdateProfileAPIVIew.as_view(), name='update_profile'),
    path('pet_type/', PetTypeAPIView.as_view(), name='pet_type'),
    path('pet/', PetListAPIView.as_view(), name='pet_list'),
    path('pet/owner/<int:pk>/', PetAddOwnerAPIVIew.as_view(), name='pet_owner'),
    path('chatroom/<int:pk>/', ChatWithUserAPIView.as_view(), name='chatroom'),
    path('chatroom/message/<str:pk>/', AddMessageAPIView.as_view(), name='message_add'),
    path('question/', QuestionAPIView.as_view(), name='question'),
    path('pet/<int:id>/', PetDetailAPIView.as_view(), name='pet_detail'),
]
