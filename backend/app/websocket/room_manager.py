from typing import Dict, List
from fastapi import WebSocket
from app.websocket.connection_manager import ConnectionManager

# This module can be used to abstract room management further if needed,
# but for now, it largely delegates to ConnectionManager.

class RoomManager:
    def __init__(self, manager: ConnectionManager):
        self.manager = manager

    async def join_room(self, user_id: int, room_name: str):
        await self.manager.join_room(user_id, room_name)

    async def leave_room(self, user_id: int, room_name: str):
        await self.manager.leave_room(user_id, room_name)

    async def send_message_to_room(self, room_name: str, message: str, exclude_user_id: Optional[int] = None):
        await self.manager.broadcast_to_room(room_name, message, exclude_user_id)
