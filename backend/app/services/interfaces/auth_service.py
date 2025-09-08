from abc import ABC, abstractmethod
from typing import Optional

from app.schemas.auth import Token, UserLogin, UserRegister
from app.schemas.user import UserCreate, UserInDB


class IAuthService(ABC):
    @abstractmethod
    async def register_user(self, user_data: UserRegister) -> UserInDB:
        pass

    @abstractmethod
    async def authenticate_user(self, user_login: UserLogin) -> Optional[UserInDB]:
        pass

    @abstractmethod
    async def create_access_token(self, user: UserInDB) -> Token:
        pass

    @abstractmethod
    async def get_current_user(self, token: str) -> UserInDB:
        pass