from rest_framework import serializers
from .models import Message, Chatroom

class MessageSerializer(serializers.ModelSerializer):
    user = serializers.CharField(source='user.username', read_only=True)

    class Meta:
        model = Message
        fields = ('id', 'user', 'text', 'created_at')


class ChatrooomListSerializer(serializers.ModelSerializer):
    # messages = serializers.SerializerMethodField()
    last_message = serializers.SerializerMethodField()

    class Meta:
        model = Chatroom
        fields = ('id', 'users', 'created_at', 'other_user', 'last_message')

    def get_other_user(self, obj):
       user = obj.users.exclude(id = self.context['request'].user.id).first()        
       return user.username

    def get_last_message(self, obj):
        message = Message.objects.filter(chatroom=obj).first()
        if message:
            return MessageSerializer(message).data
        return None

    



class ChatrooomSerializer(serializers.ModelSerializer):
    messages = serializers.SerializerMethodField()

    class Meta:
        model = Chatroom
        fields = ('id', 'users', 'created_at', 'messages')

    def get_messages(self, obj):
        messages = obj.messages.all()
        return MessageSerializer(messages, many=True).data