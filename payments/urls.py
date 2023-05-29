from django.urls import path

from .views import *

urlpatterns = [
    # path(
    #     "transaction/update/<int:id>",
    #     UpdateTransactionAPIView.as_view(),
    #     name="update-transaction",
    # ),
    path("verified/", PaymentVerifiedAPIView.as_view(), name="create-transaction"),
    # path("transaction/create/", PaymentAPIView.as_view(), name="create-transaction"),
    # # path("callback/", CallbackAPIView.as_view(), name="callback-transaction"),
    # path("payments/<str:id>/", PaymentView.as_view(), name="payment-transaction"),
    path('pay/', initiate_payment, name='pay'),
    # # path('test/', initiate2_payment, name='pay2'),
    path('callback/', callback, name='callback'),
    path('initiate/', InitiateTransactionAPIView.as_view(), name='initiate_transaction')
]
