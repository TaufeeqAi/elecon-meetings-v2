from pydantic import BaseModel
from typing import Optional, Dict, Any, List
from datetime import datetime

class DashboardStatsBase(BaseModel):
    stat_name: str
    stat_value: Dict[str, Any]
    period: str

class DashboardStatsCreate(DashboardStatsBase):
    user_id: Optional[int] = None

class DashboardStatsInDB(DashboardStatsBase):
    id: int
    user_id: Optional[int] = None
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True

class UserActivityBase(BaseModel):
    activity_type: str
    details: Optional[Dict[str, Any]] = None

class UserActivityCreate(UserActivityBase):
    user_id: int

class UserActivityInDB(UserActivityBase):
    id: int
    user_id: int
    timestamp: datetime

    class Config:
        from_attributes = True

class QuickActionBase(BaseModel):
    name: str
    action_type: str
    configuration: Optional[Dict[str, Any]] = None
    order: Optional[int] = 0

class QuickActionCreate(QuickActionBase):
    user_id: int

class QuickActionInDB(QuickActionBase):
    id: int
    user_id: int

    class Config:
        from_attributes = True

class DashboardData(BaseModel):
    total_meetings: int
    upcoming_meetings: int
    recent_activity: List[UserActivityInDB]
    quick_actions: List[QuickActionInDB]
    # Add more dashboard specific data as needed
