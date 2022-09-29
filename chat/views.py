from django.shortcuts import render
from rest_framework.views import APIView
from channels.layers import get_channel_layer
from asgiref.sync import async_to_sync
from rest_framework.response import Response
from rest_framework import generics
from django.contrib.auth import get_user_model
from .models import Chatroom, Message
from .serializers import ChatrooomSerializer, MessageSerializer

class ChatWithUserAPIView(APIView):

    def post(self, request, pk):
        user = get_user_model().objects.get(id=pk)
        chatroom = Chatroom.objects.filter(users=request.user).filter(users=user)
        if not chatroom.exists():
            chatroom = Chatroom.objects.create()
            chatroom.users.add(request.user, user)
            # chatroom.users.add(user)
        else:
            chatroom = chatroom.first()
        return Response(ChatrooomSerializer(chatroom).data)


class AddMessageAPIView(APIView):
    
    def post(self, request, pk):
        chatroom = Chatroom.objects.get(static_id=pk)
        message = Message.objects.create(
            user=request.user, chatroom=chatroom, text=request.data['text'])
        channel_layer = get_channel_layer()
        async_to_sync(channel_layer.group_send)(str(chatroom.static_id), {
            'type': 'get_message',
            'message': MessageSerializer(message).data,
        })
        for user in chatroom.users.all():
                async_to_sync(channel_layer.group_send)(str(user.id), {
                'type': 'get_message',
                'chatroom_static_id': str(chatroom.static_id),
                'message': MessageSerializer(message).data,
            })
        return Response(MessageSerializer(message).data)