from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional

from app.repositories.dashboard_repository import DashboardRepository
from app.repositories.activity_repository import UserActivityRepository
from app.schemas.dashboard import DashboardData, QuickActionCreate, QuickActionInDB, UserActivityInDB
from app.models.user import UserRole

class DashboardService:
    def __init__(
        self, 
        db: AsyncSession,
        dashboard_repository: DashboardRepository,
        activity_repository: UserActivityRepository
    ):
        self.dashboard_repository = dashboard_repository
        self.activity_repository = activity_repository
        self.db = db

    async def get_dashboard_data(self, user_id: int, user_role: UserRole) -> DashboardData:
        # Placeholder for actual data aggregation logic
        total_meetings = await self.dashboard_repository.get_total_meetings(self.db, user_id, user_role)
        upcoming_meetings = await self.dashboard_repository.get_upcoming_meetings(self.db, user_id, user_role)
        recent_activity_models = await self.activity_repository.get_recent_activity(self.db, user_id, limit=5)
        recent_activity = [UserActivityInDB(**activity.dict()) for activity in recent_activity_models]
        quick_actions_models = await self.dashboard_repository.get_quick_actions_by_user_id(self.db, user_id)
        quick_actions = [QuickActionInDB(**action.dict()) for action in quick_actions_models]

        return DashboardData(
            total_meetings=total_meetings,
            upcoming_meetings=upcoming_meetings,
            recent_activity=recent_activity,
            quick_actions=quick_actions
        )

    async def create_quick_action(self, action_in: QuickActionCreate) -> QuickActionInDB:
        action = await self.dashboard_repository.create_quick_action(self.db, action_in)
        return QuickActionInDB(**action.dict())

    async def get_quick_actions_by_user_id(self, user_id: int) -> List[QuickActionInDB]:
        actions = await self.dashboard_repository.get_quick_actions_by_user_id(self.db, user_id)
        return [QuickActionInDB(**action.dict()) for action in actions]

    async def delete_quick_action(self, action_id: int, user_id: int) -> bool:
        return await self.dashboard_repository.delete_quick_action(self.db, action_id, user_id)