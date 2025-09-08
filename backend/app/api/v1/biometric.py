from fastapi import APIRouter, Depends, HTTPException, status
from app.schemas.auth import UserLogin
from app.schemas.token import Token
from app.services.implementations.biometric_service import BiometricService
from app.core.dependencies import get_jwt_auth_service, get_biometric_service  # Add get_biometric_service
from app.api.dependencies import get_current_user
from app.services.interfaces.auth_service import IAuthService
from app.schemas.user import UserInDB

router = APIRouter()

@router.post("/login", response_model=Token)
async def biometric_login(
    user_login: UserLogin,
    biometric_service: BiometricService = Depends(get_biometric_service),  # Changed this line
    auth_service: IAuthService = Depends(get_jwt_auth_service)
):
    user = await biometric_service.authenticate_biometric(user_login.email, user_login.password)
    if not user:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid biometric credentials",
            headers={"WWW-Authenticate": "Bearer"},
        )
    token = await auth_service.create_access_token(user)
    return token

@router.post("/register", response_model=UserInDB, status_code=status.HTTP_201_CREATED)
async def register_biometric(
    user_login: UserLogin,
    biometric_service: BiometricService = Depends(get_biometric_service),  # Changed this line
    current_user: UserInDB = Depends(get_current_user)
):
    registered_user = await biometric_service.register_biometric(current_user.id, user_login.password)
    if not registered_user:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail="Biometric registration failed")
    return registered_user