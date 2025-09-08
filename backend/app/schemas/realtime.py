from pydantic import BaseModel
from typing import Any, Dict, Optional

class WebSocketMessage(BaseModel):
    event: str
    payload: Dict[str, Any]
    room: Optional[str] = None
    sender_id: Optional[int] = None

class WebSocketResponse(BaseModel):
    status: str = "success"
    message: str
    data: Optional[Dict[str, Any]] = None
