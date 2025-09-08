from typing import List, Optional

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.user import User
from app.schemas.user import UserCreate, UserUpdate


class UserRepository:
    def __init__(self, db: AsyncSession):
        self.db = db

    async def get_user_by_id(self, user_id: int) -> Optional[User]:
        result = await self.db.execute(select(User).where(User.id == user_id))
        return result.scalars().first()

    async def get_user_by_email(self, email: str) -> Optional[User]:
        result = await self.db.execute(select(User).where(User.email == email))
        return result.scalars().first()

    async def get_users(self, skip: int = 0, limit: int = 100) -> List[User]:
        result = await self.db.execute(select(User).offset(skip).limit(limit))
        return result.scalars().all()

    async def create_user(self, user_in: UserCreate) -> User:
        db_user = User(
            email=user_in.email,
            hashed_password=user_in.password,  # Expecting already hashed password
            full_name=user_in.full_name,
            role=user_in.role,
            is_active=user_in.is_active,
            is_verified=user_in.is_verified
        )
        self.db.add(db_user)
        await self.db.commit()
        await self.db.refresh(db_user)
        return db_user

    async def update_user(self, user_id: int, user_in: UserUpdate) -> Optional[User]:
        result = await self.db.execute(select(User).where(User.id == user_id))
        db_user = result.scalars().first()
        if not db_user:
            return None
        update_data = user_in.model_dump(exclude_unset=True)
        for key, value in update_data.items():
            if key == "password":  # Expecting already hashed password if provided
                setattr(db_user, "hashed_password", value)
            else:
                setattr(db_user, key, value)
        await self.db.commit()
        await self.db.refresh(db_user)
        return db_user

    async def delete_user(self, user_id: int) -> bool:
        result = await self.db.execute(select(User).where(User.id == user_id))
        db_user = result.scalars().first()
        if not db_user:
            return False
        await self.db.delete(db_user)
        await self.db.commit()
        return True
