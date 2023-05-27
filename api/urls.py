from django.urls import path, include
from .views import *
from user.views import *
from chat.views import *
from marketplace.views import *

urlpatterns = [
    path('', include('dj_rest_auth.urls')),
    path('registration/', include('dj_rest_auth.registration.urls')),
    path('rest-auth/google/', GoogleLogin.as_view(), name='google_login'),
    path('profile/', UpdateProfileAPIVIew.as_view(), name='update_profile'),
    path('owner/list/', OwnerListAPIView.as_view(), name='update_profile'),
    path('pet_type/', PetTypeAPIView.as_view(), name='pet_type'),
    path('pet/', PetListAPIView.as_view(), name='pet_list'),
    path('pet/owner/<int:pk>/', PetAddOwnerAPIVIew.as_view(), name='pet_owner'),
    path("suggestion/", SuggestionsAPIView.as_view()),
    path('swipe/add_owner/<int:pk>/', AddSwipeOwnerAPIView.as_view(), name='pet_owner'),
    path('swipe/add_pet/<int:pk>/', AddSwipePetAPIView.as_view(), name='pet_owner'),
    path('pet/adopt/<int:pk>/', PetAdoptOwnerAPIVIew.as_view(), name='pet_owner'),
    path('pet/remove/<int:pk>/', PetRemoveOwnerAPIVIew.as_view(), name='pet_owner'),
    # path('chatroom/<int:pk>/', ChatWithUserAPIView.as_view(), name='chatroom'),
    path('chatroom/message/<str:pk>/', AddMessageAPIView.as_view(), name='message_add'),
    path('chatroom/list/', ChatRoomListAPIView.as_view(), name='chatroom_list'),
    path('chatroom/', ChatRoomDetailAPIView.as_view(), name='chatroom_detail'),
    path('question/', QuestionAPIView.as_view(), name='question'),
    # path('test/', TestClassAPIView.as_view(), name='question'),
    path('pet/<int:id>/', PetDetailAPIView.as_view(), name='pet_detail'),
    path('user/reg/', UpdateRegToken.as_view(), name='reg_token'),
    path('liked_people/', LikedPeopleAPIView.as_view()),
    path('update_question/', UpdateProfileQuestionAPIView.as_view()),
    path('update_question_pet/<int:pet_id>/', UpdatePetQuestionAPIView.as_view()),
    # path('sendNotif/', SendNotifAPIView.as_view()),
    path('rescuer_adopt/<int:pk>/', PetRescuerAdoptAPIView.as_view()),
    path('report/<int:pk>/', ReportUserAPIView.as_view()),

    path('products/list/', ProductsListView.as_view(), name='product_list'),
    path('products/<int:id>/', ProductDetailAPIView.as_view(), name='product_detail'),
    path('categories/list/', CategoryListView.as_view(), name='categories_list'),

    path('profile/address/', ListCreateAddressAPIView.as_view(), name='get_post_addresses'),
    path('profile/address/<int:pk>/', RetrieveUpdateDestroyAddressAPIView.as_view(), name='get_delete_update_addresses'),
	    path('profile/delete/', DeleteUserAPIView.as_view(), name='delete_profile'),

    # path('order/', include('order.urls')),
    # path('coupons/', include('coupons.urls')),
    # path('payments/', include('payments.urls')),
    # path('ads/', include('ads.urls')),

#     path('order/', include('order.urls')),
#     path('coupons/', include('coupons.urls')),
#     path('payments/', include('payments.urls')),
#     path('ads/', include('ads.urls')),
]
