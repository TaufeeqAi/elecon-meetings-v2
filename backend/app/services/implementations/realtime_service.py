from typing import Dict, Any
from app.schemas.realtime import WebSocketMessage, WebSocketResponse
from app.websocket.connection_manager import ConnectionManager

class RealtimeService:
    async def process_websocket_message(self, sender_id: int, message: WebSocketMessage, manager: ConnectionManager) -> None:
        # This service would handle the business logic for different WebSocket events
        if message.event == "join_room":
            if message.room:
                await manager.join_room(sender_id, message.room)
                await manager.send_personal_message(WebSocketResponse(message=f"Joined room {message.room}").json(), manager.active_connections[sender_id])
            else:
                await manager.send_personal_message(WebSocketResponse(status="error", message="Room name is required").json(), manager.active_connections[sender_id])
        elif message.event == "leave_room":
            if message.room:
                await manager.leave_room(sender_id, message.room)
                await manager.send_personal_message(WebSocketResponse(message=f"Left room {message.room}").json(), manager.active_connections[sender_id])
            else:
                await manager.send_personal_message(WebSocketResponse(status="error", message="Room name is required").json(), manager.active_connections[sender_id])
        elif message.event == "send_room_message":
            if message.room and message.payload:
                response_message = WebSocketResponse(message="Room message received", data=message.payload, status="success").json()
                await manager.broadcast_to_room(message.room, response_message, exclude_user_id=sender_id)
                await manager.send_personal_message(WebSocketResponse(message="Your message sent to room", data=message.payload).json(), manager.active_connections[sender_id])
            else:
                await manager.send_personal_message(WebSocketResponse(status="error", message="Room and payload are required").json(), manager.active_connections[sender_id])
        else:
            # Handle other events or broadcast as needed
            await manager.send_personal_message(WebSocketResponse(status="error", message=f"Unknown event: {message.event}").json(), manager.active_connections[sender_id])
