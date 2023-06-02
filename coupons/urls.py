from django.urls import path, include
from .views import *
urlpatterns = [
    # path('redeem/', CouponRedeemAPIView.as_view(), name='redeemed_coupon'),
    # path('redeem/', CouponRedeemAPIView.as_view(), name='post_coupon'),
    # path('delete/<int:pk>/', ClaimedCouponDeleteAPIView.as_view(), name='delete_coupon'),
    path('list/', ListCouponAPIView.as_view(), name='list_coupon'),
    path('redeem/', CouponRedeemAPIView.as_view(), name='redeem_coupon'),
]
