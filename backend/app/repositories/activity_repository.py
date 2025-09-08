from typing import List
from sqlalchemy.orm import Session
from app.models.user_activity import UserActivity
from app.schemas.dashboard import UserActivityCreate
from datetime import datetime

class UserActivityRepository:
    async def create_activity(self, db: Session, activity_in: UserActivityCreate) -> UserActivity:
        db_activity = UserActivity(**activity_in.dict())
        db.add(db_activity)
        db.commit()
        db.refresh(db_activity)
        return db_activity

    async def get_recent_activity(self, db: Session, user_id: int, limit: int = 10) -> List[UserActivity]:
        return db.query(UserActivity).filter(UserActivity.user_id == user_id).order_by(UserActivity.timestamp.desc()).limit(limit).all()

    async def get_activity_by_type(self, db: Session, user_id: int, activity_type: str, limit: int = 10) -> List[UserActivity]:
        return db.query(UserActivity).filter(UserActivity.user_id == user_id, UserActivity.activity_type == activity_type).order_by(UserActivity.timestamp.desc()).limit(limit).all()
