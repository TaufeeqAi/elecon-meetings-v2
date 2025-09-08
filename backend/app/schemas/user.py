from typing import Optional
from pydantic import EmailStr
from app.schemas.base import BaseSchema
from app.models.user import UserRole

class UserBase(BaseSchema):
    email: EmailStr
    full_name: Optional[str] = None

class UserCreate(UserBase):
    password: str
    role: Optional[UserRole] = UserRole.ATTENDEE
    is_active: Optional[bool] = True
    is_verified: Optional[bool] = False

class UserUpdate(UserBase):
    password: Optional[str] = None
    full_name: Optional[str] = None
    role: Optional[UserRole] = None
    is_active: Optional[bool] = None
    is_verified: Optional[bool] = None

class UserInDB(UserBase):
    id: int
    hashed_password: str
    role: UserRole
    is_active: bool
    is_verified: bool

    class Config:
        from_attributes = True

# Add this class for API responses
class UserResponse(UserBase):
    id: int
    role: UserRole
    is_active: bool
    is_verified: bool

    class Config:
        from_attributes = True