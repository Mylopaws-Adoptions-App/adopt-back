import json
from channels.generic.websocket import AsyncWebsocketConsumer

class CustomerTrackingConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        self.vehicle_id = self.scope['url_route']['kwargs']['vehicle_id']
        self.group_name = f'vehicle_{self.vehicle_id}'

        await self.channel_layer.group_add(
            self.group_name,
            self.channel_name
        )

        await self.accept()

    async def disconnect(self, close_code):
        await self.channel_layer.group_discard(
            self.group_name,
            self.channel_name
        )

    async def location_update(self, event):
        latitude = event['latitude']
        longitude = event['longitude']

        await self.send(text_data=json.dumps({
            'latitude': latitude,
            'longitude': longitude
        }))
