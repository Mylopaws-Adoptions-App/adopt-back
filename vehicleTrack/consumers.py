import json
import logging
from channels.generic.websocket import AsyncWebsocketConsumer

logger = logging.getLogger(__name__)

class CustomerTrackingConsumer(AsyncWebsocketConsumer):
    async def connect(self):
        try:
            self.vehicle_id = self.scope['url_route']['kwargs']['vehicle_id']
            self.group_name = f'vehicle_{self.vehicle_id}'
            logger.info(f"Connecting to vehicle group: {self.group_name}")

            await self.channel_layer.group_add(
                self.group_name,
                self.channel_name
            )
            logger.info("Added to group")

            await self.accept()
            logger.info("WebSocket connection accepted")
        except Exception as e:
            logger.error(f"Error during WebSocket connection: {e}")
            await self.close()

    async def disconnect(self, close_code):
        try:
            logger.info(f"Disconnecting from vehicle group: {self.group_name}")
            await self.channel_layer.group_discard(
                self.group_name,
                self.channel_name
            )
            logger.info("Removed from group")
        except Exception as e:
            logger.error(f"Error during WebSocket disconnection: {e}")

    async def location_update(self, event):
        try:
            latitude = event['latitude']
            longitude = event['longitude']
            logger.info(f"Location update received: {latitude}, {longitude}")

            await self.send(text_data=json.dumps({
                'latitude': latitude,
                'longitude': longitude
            }))
            logger.info("Location update sent")
        except Exception as e:
            logger.error(f"Error during location update: {e}")
