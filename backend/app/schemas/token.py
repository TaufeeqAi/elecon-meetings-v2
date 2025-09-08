from pydantic import BaseModel
from datetime import datetime

class Token(BaseModel):
    access_token: str
    token_type: str

class TokenPayload(BaseModel):
    sub: str = None
    email: str = None
    role: str = None
    exp: datetime = None

class RefreshTokenCreate(BaseModel):
    user_id: int
    token: str
    expires_at: datetime

class RefreshTokenInDB(RefreshTokenCreate):
    id: int
    created_at: datetime
    revoked: bool

    class Config:
        from_attributes = True
