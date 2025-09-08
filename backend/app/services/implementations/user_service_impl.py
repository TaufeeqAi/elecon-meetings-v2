from typing import List, Optional

from app.repositories.user_repository import UserRepository
from app.schemas.user import UserCreate, UserInDB, UserUpdate
from app.services.interfaces.user_service import IUserService


class UserServiceImpl(IUserService):
    def __init__(
        self, 
        user_repository: UserRepository
    ):
        self.user_repository = user_repository

    async def get_user_by_id(self, user_id: int) -> Optional[UserInDB]:
        user = await self.user_repository.get_user_by_id(user_id)
        if user:
            return UserInDB.model_validate(user)
        return None

    async def get_user_by_email(self, email: str) -> Optional[UserInDB]:
        user = await self.user_repository.get_user_by_email(email)
        if user:
            return UserInDB.model_validate(user)
        return None

    async def get_users(self, skip: int = 0, limit: int = 100) -> List[UserInDB]:
        users = await self.user_repository.get_users(skip=skip, limit=limit)
        return [UserInDB.model_validate(user) for user in users]

    async def create_user(self, user: UserCreate) -> UserInDB:
        user = await self.user_repository.create_user(user)
        return UserInDB.model_validate(user)

    async def update_user(self, user_id: int, user: UserUpdate) -> Optional[UserInDB]:
        updated_user = await self.user_repository.update_user(user_id, user)
        if updated_user:
            return UserInDB.model_validate(updated_user)
        return None

    async def delete_user(self, user_id: int) -> bool:
        return await self.user_repository.delete_user(user_id)
