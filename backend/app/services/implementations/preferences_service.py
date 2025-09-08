from sqlalchemy.ext.asyncio import AsyncSession
from typing import Optional

from app.repositories.preferences_repository import UserPreferencesRepository
from app.schemas.preferences import UserPreferencesCreate, UserPreferencesInDB, UserPreferencesUpdate

class UserPreferencesService:
    def __init__(self, db: AsyncSession, preferences_repository: UserPreferencesRepository):
        self.preferences_repository = preferences_repository
        self.db = db

    async def create_preferences(self, preferences_in: UserPreferencesCreate) -> UserPreferencesInDB:
        preferences = await self.preferences_repository.create_preferences(self.db, preferences_in)
        return UserPreferencesInDB(**preferences.dict())

    async def get_preferences_by_user_id(self, user_id: int) -> Optional[UserPreferencesInDB]:
        preferences = await self.preferences_repository.get_preferences_by_user_id(self.db, user_id)
        if preferences:
            return UserPreferencesInDB(**preferences.dict())
        return None

    async def update_preferences(self, user_id: int, preferences_update: UserPreferencesUpdate) -> Optional[UserPreferencesInDB]:
        updated_preferences = await self.preferences_repository.update_preferences(self.db, user_id, preferences_update)
        if updated_preferences:
            return UserPreferencesInDB(**updated_preferences.dict())
        return None

    async def delete_preferences(self, user_id: int) -> bool:
        return await self.preferences_repository.delete_preferences(self.db, user_id)