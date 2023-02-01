from rest_framework import serializers
from user.serializers import ProfileSerializer
from .models import Message, Chatroom
from datetime import timedelta
from django.utils import timezone
from api.serializers import PetListSerializer

class MessageSerializer(serializers.ModelSerializer):
    user = serializers.CharField(source='user.username', read_only=True)
    name = serializers.CharField(source='user.profile.name', read_only=True)

    class Meta:
        model = Message
        fields = ('id', 'user', 'text', 'created_at', 'image', 'name')


class ChatrooomListSerializer(serializers.ModelSerializer):
    # messages = serializers.SerializerMethodField()
    last_message = serializers.SerializerMethodField()
    user = serializers.SerializerMethodField()

    class Meta:
        model = Chatroom
        fields = ('id', 'user', 'created_at', 'last_message', 'static_id')

    def get_user(self, obj):
        user = obj.users.exclude(id = self.context['request'].user.id).first()        
        return ProfileSerializer(user.profile).data
       

    def get_last_message(self, obj):
        message = Message.objects.filter(chatroom=obj).first()
        if message:
            return MessageSerializer(message).data
        return None

    



class ChatrooomSerializer(serializers.ModelSerializer):
    messages = serializers.SerializerMethodField()
    user = serializers.SerializerMethodField()
    pets = serializers.SerializerMethodField()

    class Meta:
        model = Chatroom
        fields = ('id', 'user', 'created_at', 'messages', 'pets', 'static_id')

    def get_messages(self, obj):
        messages = obj.messages.all()
        return MessageSerializer(messages, many=True).data

    def get_user(self, obj):
        user = obj.users.exclude(id = self.context['request'].user.id).first()        
        return ProfileSerializer(user.profile).data

    def get_pets(self, obj):
        some_day_last_week = timezone.now().date() - timedelta(days=7)
        monday_of_last_week = some_day_last_week - \
            timedelta(days=(some_day_last_week.isocalendar()[2] - 1))
        monday_of_this_week = monday_of_last_week + timedelta(days=7)
        owner = obj.users.exclude(profile__job="Rescuer").first()
        rescuer = obj.users.exclude(profile__job="Owner").first()
        pets = rescuer.rescued_pets.filter(swipes__id=owner.profile.id).exclude(
            owner_swipes__owner=self.context['request'].user.profile, owner_swipes__created_at__lte=monday_of_this_week)
        return PetListSerializer(pets, many=True).data
