from rest_framework import serializers


class PasswordChangeConfirmSerializer(serializers.Serializer):
    otp = serializers.CharField(required=True)
    password = serializers.CharField(required=True)
