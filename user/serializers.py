from rest_framework import serializers
from .models import Profile, Address
from dj_rest_auth.models import TokenModel
from api.serializers import PetListSerializer
import json

class ProfileSerializer(serializers.ModelSerializer):
    photo = serializers.SerializerMethodField(read_only=True)
    username = serializers.SerializerMethodField(read_only=True)
    data = serializers.SerializerMethodField()
    rescued_pets = serializers.SerializerMethodField()

    class Meta:
        model = Profile
        fields = ('id', 'username', 'user', 'job', 'created_at', 'photo',
                  'data', 'reg_token', 'name', 'age', 'email', "rescued_pets", 'bio')
        read_only_fields = ('id', 'user', 'created_at', 'photo', 'usename', 'rescued_pets')

    def get_username(selq, instance):
        return instance.user.username

    def get_data(self, obj):
        if obj.data:
            if type(obj.data) == str:
                k = obj.data.replace("\n", '\\n')
                return json.loads(k)
            return json.loads(obj.data)



    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links
    
    def get_rescued_pets(self, request):
        return PetListSerializer(request.user.rescued_pets.filter(is_deleted=False), many=True).data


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

class AddressSerializer(serializers.ModelSerializer):
    user = serializers.ReadOnlyField(source='user.username')
    class Meta:
        model = Address
        fields = '__all__'