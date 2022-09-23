from rest_framework import serializers
from .models import Profile

class ProfileSerializer(serializers.ModelSerializer):

    class Meta:
        model = Profile
        fields = ('id', 'user', 'job', 'created_at', 'phone_number')
        read_only_fields = ('id', 'user', 'created_at', 'phone_number')