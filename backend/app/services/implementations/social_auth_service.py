from fastapi import Depends, HTTPException, status
from sqlalchemy.orm import Session
from app.database.session import get_db
from app.repositories.user_repository import UserRepository
from app.schemas.user import UserInDB, UserCreate
from app.core.security import get_password_hash
from app.utils.social_auth import verify_google_token, verify_apple_token # Assuming these exist

class SocialAuthService:
    def __init__(
        self, 
        user_repository: UserRepository = Depends(UserRepository),
        db: Session = Depends(get_db)
    ):
        self.user_repository = user_repository
        self.db = db

    async def authenticate_social_user(self, provider: str, token: str) -> UserInDB:
        if provider == "google":
            user_info = await verify_google_token(token)
        elif provider == "apple":
            user_info = await verify_apple_token(token)
        else:
            raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail="Unsupported social provider")

        if not user_info:
            raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid social token")

        user = await self.user_repository.get_user_by_email(self.db, user_info["email"])
        if not user:
            # Register new user if not found
            user_in = UserCreate(
                email=user_info["email"],
                password=get_password_hash(token), # Use token or a generated password for social users
                full_name=user_info.get("name", ""),
                is_active=True,
                is_verified=True
            )
            user = await self.user_repository.create_user(self.db, user_in)
        
        return UserInDB(**user.dict())
