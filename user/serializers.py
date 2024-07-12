import json
import re

from django.contrib.auth.models import Permission
from django.contrib.auth import get_user_model
from django.db.models import Q
from dj_rest_auth.models import TokenModel
from rest_framework import serializers

from .models import Profile, Address, Category, Subcategory
from api.serializers import PetListSerializer

UserModel = get_user_model()


class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = ['id', 'name']


class SubcategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Subcategory
        fields = ['id', 'name', 'category']


class ProfileSerializer(serializers.ModelSerializer):
    photo = serializers.SerializerMethodField(read_only=True)
    username = serializers.SerializerMethodField(read_only=True)
    data = serializers.SerializerMethodField()
    rescued_pets = serializers.SerializerMethodField()
    categories = CategorySerializer(many=True, read_only=True)
    subcategories = SubcategorySerializer(many=True, read_only=True)

    class Meta:
        model = Profile
        fields = ('id', 'username', 'user', 'job', 'created_at', 'photo',
                  'data', 'reg_token', 'name', 'age', 'email', "rescued_pets", 'bio', 'categories', 'subcategories')
        read_only_fields = ('id', 'user', 'created_at',
                            'photo', 'username', 'rescued_pets')

    def get_username(self, instance):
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


class UserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)
    password1 = serializers.CharField(write_only=True)

    def create(self, validated_data):
        user = UserModel.objects.create_user(
            username=validated_data['username'],
            password=validated_data['password'],
            is_staff=True,
            is_seller=True,

        )

        permission = Permission.objects.filter(
            (Q(codename__contains='product') | Q(codename__contains='order')) & ~Q(
                codename__contains='delete')
        )

        for i in permission:
            user.user_permissions.add(i)

        return user

    def validate(self, data):
        errors = {}
        required_fields = ['username', 'password', 'password1']
        for field in required_fields:
            if field not in data:
                errors[field] = 'This field is required.'

        if errors:
            raise serializers.ValidationError(errors)

        mobile_regex = '^[0-9]{10}$'

        username = data.get('username')

        if data.get('password') != data.get('password1'):
            raise serializers.ValidationError(
                {"password": "Password and Confirm password doesn't match."})

        if len(username) > 10:
            raise serializers.ValidationError(
                {"username": 'A minimum of 10 digit mobile number is required.'})
        elif not re.search(mobile_regex, username):
            raise serializers.ValidationError(
                {"username": "Phone number up to 10 digits allowed."})

        return data

    class Meta:
        model = UserModel
        fields = ("id", "username", "password", "password1",)
