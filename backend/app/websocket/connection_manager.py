from typing import Dict, List, Optional
from fastapi import WebSocket

class ConnectionManager:
    def __init__(self):
        self.active_connections: Dict[int, WebSocket] = {}
        self.room_connections: Dict[str, List[WebSocket]] = {}

    async def connect(self, websocket: WebSocket, user_id: int):
        await websocket.accept()
        self.active_connections[user_id] = websocket

    def disconnect(self, websocket: WebSocket, user_id: int):
        del self.active_connections[user_id]
        # Also remove from any rooms
        for room_name, connections in self.room_connections.items():
            if websocket in connections:
                connections.remove(websocket)
                if not connections:
                    del self.room_connections[room_name]

    async def send_personal_message(self, message: str, websocket: WebSocket):
        await websocket.send_text(message)

    async def broadcast(self, message: str):
        for connection in self.active_connections.values():
            await connection.send_text(message)

    async def join_room(self, user_id: int, room_name: str):
        websocket = self.active_connections.get(user_id)
        if websocket:
            if room_name not in self.room_connections:
                self.room_connections[room_name] = []
            self.room_connections[room_name].append(websocket)

    async def leave_room(self, user_id: int, room_name: str):
        websocket = self.active_connections.get(user_id)
        if websocket and room_name in self.room_connections and websocket in self.room_connections[room_name]:
            self.room_connections[room_name].remove(websocket)
            if not self.room_connections[room_name]:
                del self.room_connections[room_name]

    async def broadcast_to_room(self, room_name: str, message: str, exclude_user_id: Optional[int] = None):
        if room_name in self.room_connections:
            for connection in self.room_connections[room_name]:
                # Exclude sender if specified
                if exclude_user_id and connection == self.active_connections.get(exclude_user_id):
                    continue
                await connection.send_text(message)
