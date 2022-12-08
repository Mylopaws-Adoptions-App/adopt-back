from rest_framework import serializers
from .models import Profile
from dj_rest_auth.models import TokenModel
import json

class ProfileSerializer(serializers.ModelSerializer):
    photo = serializers.SerializerMethodField(read_only=True)
    username = serializers.SerializerMethodField(read_only=True)
    data = serializers.SerializerMethodField()

    class Meta:
        model = Profile
        fields = ('id', 'username', 'user', 'job', 'created_at', 'photo', 'data', 'reg_token', 'name')
        read_only_fields = ('id', 'user', 'created_at', 'photo', 'usename')

    def get_username(selq, instance):
        return instance.user.username

    def get_data(self, obj):
        if obj.data and isinstance(obj.data, str):
            return json.loads(obj.data)
        elif obj.data:
            return obj.data


    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links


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
