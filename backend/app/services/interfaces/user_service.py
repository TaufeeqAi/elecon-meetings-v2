from abc import ABC, abstractmethod
from typing import List, Optional

from app.schemas.user import UserCreate, UserInDB, UserUpdate


class IUserService(ABC):
    @abstractmethod
    async def get_user_by_id(self, user_id: int) -> Optional[UserInDB]:
        pass

    @abstractmethod
    async def get_user_by_email(self, email: str) -> Optional[UserInDB]:
        pass

    @abstractmethod
    async def get_users(self, skip: int = 0, limit: int = 100) -> List[UserInDB]:
        pass

    @abstractmethod
    async def create_user(self, user: UserCreate) -> UserInDB:
        pass

    @abstractmethod
    async def update_user(self, user_id: int, user: UserUpdate) -> Optional[UserInDB]:
        pass

    @abstractmethod
    async def delete_user(self, user_id: int) -> bool:
        pass