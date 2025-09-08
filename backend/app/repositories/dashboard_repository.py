from typing import List, Optional
from sqlalchemy.orm import Session
from app.models.dashboard_stats import DashboardStats
from app.models.quick_action import QuickAction
from app.schemas.dashboard import DashboardStatsCreate, QuickActionCreate
from app.models.user import UserRole
from datetime import datetime

class DashboardRepository:
    async def get_total_meetings(self, db: Session, user_id: int, user_role: UserRole) -> int:
        # Placeholder: In a real app, this would query meeting models
        if user_role == UserRole.MANAGER:
            return 150 # Example for manager
        return 50 # Example for attendee

    async def get_upcoming_meetings(self, db: Session, user_id: int, user_role: UserRole) -> int:
        # Placeholder: In a real app, this would query meeting models for upcoming meetings
        if user_role == UserRole.MANAGER:
            return 10
        return 3

    async def create_dashboard_stat(self, db: Session, stat_in: DashboardStatsCreate) -> DashboardStats:
        db_stat = DashboardStats(**stat_in.dict())
        db.add(db_stat)
        db.commit()
        db.refresh(db_stat)
        return db_stat

    async def get_dashboard_stats(self, db: Session, user_id: Optional[int] = None, stat_name: Optional[str] = None) -> List[DashboardStats]:
        query = db.query(DashboardStats)
        if user_id:
            query = query.filter(DashboardStats.user_id == user_id)
        if stat_name:
            query = query.filter(DashboardStats.stat_name == stat_name)
        return query.all()

    async def create_quick_action(self, db: Session, action_in: QuickActionCreate) -> QuickAction:
        db_action = QuickAction(**action_in.dict())
        db.add(db_action)
        db.commit()
        db.refresh(db_action)
        return db_action

    async def get_quick_actions_by_user_id(self, db: Session, user_id: int) -> List[QuickAction]:
        return db.query(QuickAction).filter(QuickAction.user_id == user_id).order_by(QuickAction.order).all()

    async def delete_quick_action(self, db: Session, action_id: int, user_id: int) -> bool:
        db_action = db.query(QuickAction).filter(QuickAction.id == action_id, QuickAction.user_id == user_id).first()
        if not db_action:
            return False
        db.delete(db_action)
        db.commit()
        return True
