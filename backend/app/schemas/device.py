from pydantic import BaseModel
from typing import Optional
from datetime import datetime

class DeviceBase(BaseModel):
    device_id: str
    device_type: str
    fcm_token: Optional[str] = None

class DeviceCreate(DeviceBase):
    user_id: int

class DeviceUpdate(BaseModel):
    fcm_token: Optional[str] = None
    is_active: Optional[bool] = None

class DeviceInDB(DeviceBase):
    id: int
    user_id: int
    is_active: bool
    last_login_at: datetime
    created_at: datetime

    class Config:
        from_attributes = True
