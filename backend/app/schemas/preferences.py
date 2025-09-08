from pydantic import BaseModel
from typing import Optional, Dict, Any
from datetime import datetime

class UserPreferencesBase(BaseModel):
    theme: Optional[str] = "light"
    notifications_enabled: Optional[bool] = True
    language: Optional[str] = "en"
    settings: Optional[Dict[str, Any]] = {}

class UserPreferencesCreate(UserPreferencesBase):
    user_id: int

class UserPreferencesUpdate(UserPreferencesBase):
    pass

class UserPreferencesInDB(UserPreferencesBase):
    id: int
    user_id: int
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True
