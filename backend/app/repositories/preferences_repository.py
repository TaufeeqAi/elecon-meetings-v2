from typing import Optional
from sqlalchemy.orm import Session
from app.models.user_preferences import UserPreferences
from app.schemas.preferences import UserPreferencesCreate, UserPreferencesUpdate

class UserPreferencesRepository:
    async def create_preferences(self, db: Session, preferences_in: UserPreferencesCreate) -> UserPreferences:
        db_preferences = UserPreferences(**preferences_in.dict())
        db.add(db_preferences)
        db.commit()
        db.refresh(db_preferences)
        return db_preferences

    async def get_preferences_by_user_id(self, db: Session, user_id: int) -> Optional[UserPreferences]:
        return db.query(UserPreferences).filter(UserPreferences.user_id == user_id).first()

    async def update_preferences(self, db: Session, user_id: int, preferences_update: UserPreferencesUpdate) -> Optional[UserPreferences]:
        db_preferences = db.query(UserPreferences).filter(UserPreferences.user_id == user_id).first()
        if not db_preferences:
            return None
        update_data = preferences_update.dict(exclude_unset=True)
        for key, value in update_data.items():
            setattr(db_preferences, key, value)
        db.add(db_preferences)
        db.commit()
        db.refresh(db_preferences)
        return db_preferences

    async def delete_preferences(self, db: Session, user_id: int) -> bool:
        db_preferences = db.query(UserPreferences).filter(UserPreferences.user_id == user_id).first()
        if not db_preferences:
            return False
        db.delete(db_preferences)
        db.commit()
        return True
