from rest_framework import serializers
from .models import Profile
from dj_rest_auth.models import TokenModel

class ProfileSerializer(serializers.ModelSerializer):

    class Meta:
        model = Profile
        fields = ('id', 'user', 'job', 'created_at')
        read_only_fields = ('id', 'user', 'created_at')


class CustomTokenSerializer(serializers.ModelSerializer):
    profile = serializers.SerializerMethodField()

    class Meta:
        model = TokenModel
        fields = ('key', 'profile', 'user')

    def get_profile(self, obj):
        profile = Profile.objects.filter(user=obj.user).first()
        if not profile:
            profile = Profile.objects.create(user=obj.user)
        return ProfileSerializer(profile).data
