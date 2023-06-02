import json
from .models import *
from django.db.models import Q
from channels.db import database_sync_to_async
from .serializers import MessageSerializer
from channels.generic.websocket import AsyncWebsocketConsumer


class ChatroomDetailStatus(AsyncWebsocketConsumer):
    async def connect(self):
        self.user = self.scope['user']
        self.profile = await database_sync_to_async(self.get_profile)()
        self.chatroom = await database_sync_to_async(self.get_chatroom)()
        self.room_group_name = self.chatroom.static_id
        await self.channel_layer.group_add(str(self.room_group_name), self.channel_name)
        await self.accept()

    def get_profile(self):
        return self.user.profile

    def get_chatroom(self):
        return Chatroom.objects.filter(users__id=self.user.id).filter(static_id=self.scope['url_route']['kwargs']['chatroom_id']).first()

    async def disconnect(self, close_code):
        await self.channel_layer.group_discard(
            self.room_group_name,
            self.channel_name)

    async def receive(self, text_data):
        text_data_json = json.loads(text_data)
        self.send(text_data=json.dumps(text_data_json))

    async def get_message(self, event):
        # await database_sync_to_async(self.read_message)(event)
        await self.send(text_data=json.dumps(event))

    # def read_message(self, event):
    #     message = Message.objects.filter(
    #         static_id=event['message']['static_id']).first()
    #     if message and message.profile != self.profile:
    #         message.read = True
    #         message.save()


class ChatroomStatus(AsyncWebsocketConsumer):
    async def connect(self):
        self.user = self.scope['user']
        self.profile = await database_sync_to_async(self.get_profile)()
        self.room_group_name = self.user.id
        await self.channel_layer.group_add(self.room_group_name, self.channel_name)
        await self.accept()

    def get_profile(self):
        return self.user.profile

    async def disconnect(self, close_code):
        await self.channel_layer.group_discard(
            self.room_group_name,
            self.channel_name)

    async def receive(self, text_data):
        text_data_json = json.loads(text_data)
        self.send(text_data=json.dumps(text_data_json))

    async def get_message(self, event):
        await self.send(text_data=json.dumps(event))
