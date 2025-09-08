from datetime import datetime, timedelta
from typing import Optional

from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from jose import JWTError, jwt
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.core.security import verify_password, get_password_hash
from app.schemas.auth import Token, UserLogin, UserRegister
from app.schemas.user import UserCreate, UserInDB
from app.services.interfaces.auth_service import IAuthService
from app.repositories.user_repository import UserRepository

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="api/v1/auth/login")

class JWTAuthService(IAuthService):
    def __init__(
        self, 
        db: AsyncSession
    ):
        self.user_repository = UserRepository(db)

    async def register_user(self, user_data: UserRegister) -> UserInDB:
        hashed_password = get_password_hash(user_data.password)
        user_in = UserCreate(
            email=user_data.email,
            password=hashed_password,  # Pass hashed password to repository
            full_name=user_data.full_name,
            role=user_data.role, # Assuming role is part of UserRegister or has a default
            is_active=True,
            is_verified=False
        )
        user = await self.user_repository.get_user_by_email(user_in.email)
        if user:
            raise HTTPException(
                status_code=status.HTTP_400_BAD_REQUEST,
                detail="An account with this email already exists.",
            )
        user = await self.user_repository.create_user(user_in)
        return UserInDB.model_validate(user)

    async def authenticate_user(self, user_login: UserLogin) -> Optional[UserInDB]:
        user = await self.user_repository.get_user_by_email(user_login.email)
        if not user or not verify_password(user_login.password, user.hashed_password):
            return None
        return UserInDB.model_validate(user)

    async def create_access_token(self, user: UserInDB) -> Token:
        to_encode = {"sub": str(user.id), "email": user.email, "role": user.role.value}
        expire = datetime.utcnow() + timedelta(minutes=settings.ACCESS_TOKEN_EXPIRE_MINUTES)
        to_encode.update({"exp": expire})
        encoded_jwt = jwt.encode(to_encode, settings.SECRET_KEY, algorithm=settings.ALGORITHM)
        return Token(access_token=encoded_jwt, token_type="bearer")

    async def get_current_user(self, token: str = Depends(oauth2_scheme)) -> UserInDB:
        credentials_exception = HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Could not validate credentials",
            headers={"WWW-Authenticate": "Bearer"},
        )
        try:
            payload = jwt.decode(token, settings.SECRET_KEY, algorithms=[settings.ALGORITHM])
            user_id: str = payload.get("sub")
            if user_id is None:
                raise credentials_exception
        except JWTError:
            raise credentials_exception
        user = await self.user_repository.get_user_by_id(int(user_id))
        if user is None:
            raise credentials_exception
        return UserInDB.model_validate(user)