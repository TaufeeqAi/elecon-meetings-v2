import logging

from fastapi import APIRouter, Depends, HTTPException, status
from fastapi.security import OAuth2PasswordRequestForm

from app.core.dependencies import get_jwt_auth_service, get_user_service
from app.schemas import auth as auth_schema, user as user_schema
from app.services.interfaces.auth_service import IAuthService
from app.services.interfaces.user_service import IUserService

# Initialize a logger for this module
logger = logging.getLogger(__name__)

router = APIRouter()

@router.post("/register", response_model=user_schema.UserResponse, status_code=status.HTTP_201_CREATED)
async def register_user(
    user_in: user_schema.UserCreate,
    auth_service: IAuthService = Depends(get_jwt_auth_service)
):
    logger.info(f"Received registration request for email: {user_in.email}")
    
    try:
        new_user = await auth_service.register_user(user_in)
        logger.info(f"Successfully registered new user with email: {new_user.email}")
        return new_user
    except HTTPException as e:
        logger.warning(f"Registration failed for email {user_in.email}: {e.detail}")
        raise e
    except Exception as e:
        logger.error(f"An unexpected error occurred during registration for email {user_in.email}: {e}")
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail="An unexpected error occurred during registration.",
        )

@router.post("/login", response_model=auth_schema.Token)
async def login_for_access_token(
    form_data: OAuth2PasswordRequestForm = Depends(),
    auth_service: IAuthService = Depends(get_jwt_auth_service),
):
    logger.info(f"Received login request for email: {form_data.username}")

    user = await auth_service.authenticate_user(
        auth_schema.UserLogin(email=form_data.username, password=form_data.password)
    )

    if not user:
        logger.warning(f"Login failed: Incorrect email or password for user: {form_data.username}")
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Incorrect email or password",
            headers={"WWW-Authenticate": "Bearer"},
        )
    
    access_token = await auth_service.create_access_token(user)
    logger.info(f"Login successful for user: {user.email}. Access token created.")
    return access_token
