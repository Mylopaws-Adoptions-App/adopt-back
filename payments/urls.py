from django.urls import path

from .views import *

urlpatterns = [
    path(
        "transaction/update/<int:id>",
        UpdateTransactionAPIView.as_view(),
        name="update-transaction",
    ),
    path("transaction/create/", PaymentAPIView.as_view(), name="create-transaction"),
    path("callback/", CallbackAPIView.as_view(), name="callback-transaction"),
    path("payments/<str:id>/", PaymentView.as_view(), name="payment-transaction"),
]