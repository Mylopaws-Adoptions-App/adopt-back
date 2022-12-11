from django.shortcuts import render
from rest_framework.views import APIView
from channels.layers import get_channel_layer
from asgiref.sync import async_to_sync
from utils.sendnotif import sendnotif
from rest_framework.response import Response
from rest_framework import generics
from django.contrib.auth import get_user_model
from .models import Chatroom, Message
from .serializers import ChatrooomSerializer, MessageSerializer, ChatrooomListSerializer



class ChatRoomDetailAPIView(generics.RetrieveAPIView):
    serializer_class = ChatrooomSerializer
    queryset = Chatroom.objects.all()

    def get_object(self):
        return Chatroom.objects.filter(users__id=self.request.user.id).filter(static_id=self.request.data['chatroom_id']).first()


class ChatRoomListAPIView(generics.ListAPIView):
    serializer_class = ChatrooomListSerializer
    queryset = Chatroom.objects.all()

    def get_queryset(self):
        return Chatroom.objects.filter(users__id=self.request.user.id)


class AddMessageAPIView(APIView):
    
    def post(self, request, pk):
        chatroom:Chatroom = Chatroom.objects.get(static_id=pk)
        message = Message.objects.create(
            user=request.user, chatroom=chatroom, text=request.data.get('text'), image=request.data.get('image'))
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
        profile = chatroom.users.exclude(id=request.user.id).first().profile
        if profile.reg_token:
            sendnotif(profile.reg_token, "You Have a message", f"You have a message from {request.user.profile.name}")
        return Response(MessageSerializer(message).data)