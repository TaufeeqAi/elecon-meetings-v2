from fastapi import WebSocket
from app.schemas.realtime import WebSocketMessage, WebSocketResponse
from app.websocket.connection_manager import ConnectionManager
from app.services.implementations.realtime_service import RealtimeService

async def handle_message(websocket: WebSocket, user_id: int, message: WebSocketMessage, manager: ConnectionManager):
    realtime_service = RealtimeService() # Instantiate the service
    await realtime_service.process_websocket_message(user_id, message, manager)
