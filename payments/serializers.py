from rest_framework import serializers

from user.serializers import ProfileSerializer

from .models import *


class CreateTransactionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Transaction
        fields = "__all__"
        read_only_fields = ("static_id", "order_id", "profile", "checksum")


class ListTransactionSerializer(serializers.ModelSerializer):
    profile = ProfileSerializer

    class Meta:
        model = Transaction
        fields = "__all__"
        read_only_fields = ("static_id", "order_id", "profile", "checksum")