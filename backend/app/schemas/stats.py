from pydantic import BaseModel
from typing import Dict, Any, Optional
from datetime import datetime

class RealtimeStat(BaseModel):
    name: str
    value: Any
    timestamp: datetime = datetime.utcnow()
    metadata: Optional[Dict[str, Any]] = None

class RealtimeStatsResponse(BaseModel):
    event: str = "stats_update"
    data: RealtimeStat
