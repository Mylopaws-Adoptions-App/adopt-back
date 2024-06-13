import json
from channels.generic.websocket import AsyncWebsocketConsumer
from channels.layers import get_channel_layer
from vehicleTrack.models import Vehicle

class SellerTrackingConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        self.vehicle_id = self.scope['url_route']['kwargs']['vehicle_id']
        self.group_name = f'seller_{self.vehicle_id}'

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

    async def receive(self, text_data):
        data = json.loads(text_data)
        latitude = data['latitude']
        longitude = data['longitude']

        # Update the vehicle's location in the database
        await self.update_vehicle_location(self.vehicle_id, latitude, longitude)

        # Broadcast the location update to the backend for customer app
        channel_layer = get_channel_layer()
        await channel_layer.group_send(
            f'vehicle_{self.vehicle_id}',
            {
                'type': 'location_update',
                'latitude': latitude,
                'longitude': longitude
            }
        )

    async def update_vehicle_location(self, vehicle_id, latitude, longitude):
        # Use Django ORM to update the vehicle location
        try:
            vehicle = await Vehicle.objects.aget(id=vehicle_id)
            vehicle.latitude = latitude
            vehicle.longitude = longitude
            await vehicle.asave()
        except Vehicle.DoesNotExist:
            # Handle the case where the vehicle does not exist
            pass
