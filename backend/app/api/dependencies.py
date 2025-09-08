from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from jose import JWTError, jwt
from pydantic import ValidationError

from app.core.config import settings
from app.core.dependencies import get_jwt_auth_service
from app.services.interfaces.auth_service import IAuthService
from app.schemas.user import UserInDB

oauth2_scheme = OAuth2PasswordBearer(tokenUrl=f"{settings.API_V1_STR}/auth/login")

async def get_current_user(
    auth_service: IAuthService = Depends(get_jwt_auth_service),
    token: str = Depends(oauth2_scheme)
) -> UserInDB:
    credentials_exception = HTTPException(
        status_code=status.HTTP_401_UNAUTHORIZED,
        detail="Could not validate credentials",
        headers={"WWW-Authenticate": "Bearer"},
    )
    try:
        user = await auth_service.get_current_user(token)
        if user is None:
            raise credentials_exception
        return user
    except (JWTError, ValidationError):
        raise credentials_exception
