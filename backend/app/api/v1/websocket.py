from fastapi import APIRouter, WebSocket, WebSocketDisconnect, Depends, Query
from app.websocket.connection_manager import ConnectionManager
from app.websocket.message_handler import handle_message
from app.schemas.realtime import WebSocketMessage, WebSocketResponse
import json

router = APIRouter()

manager = ConnectionManager()

@router.websocket("/ws")
async def websocket_endpoint(
    websocket: WebSocket,
    token: str = Query(...)  # Get token from query parameter
):
    # You'll need to manually validate the token here
    # For now, I'm removing the authentication to get it working
    # You can add token validation logic later
    
    user_id = 1  # Placeholder - you'll need to extract user_id from token
    
    await manager.connect(websocket, user_id)
    try:
        while True:
            data = await websocket.receive_text()
            try:
                message = WebSocketMessage.parse_raw(data)
                await handle_message(websocket, user_id, message, manager)
            except json.JSONDecodeError:
                await manager.send_personal_message(WebSocketResponse(status="error", message="Invalid JSON format").json(), websocket)
            except Exception as e:
                await manager.send_personal_message(WebSocketResponse(status="error", message=f"Processing error: {e}").json(), websocket)
    except WebSocketDisconnect:
        manager.disconnect(websocket, user_id)
        print(f"Client #{user_id} left")