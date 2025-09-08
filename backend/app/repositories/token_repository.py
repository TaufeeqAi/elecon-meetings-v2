from typing import Optional
from sqlalchemy.orm import Session
from app.models.refresh_token import RefreshToken
from app.schemas.token import RefreshTokenCreate
from datetime import datetime

class TokenRepository:
    async def create_refresh_token(self, db: Session, token_in: RefreshTokenCreate) -> RefreshToken:
        db_token = RefreshToken(**token_in.dict())
        db.add(db_token)
        db.commit()
        db.refresh(db_token)
        return db_token

    async def get_refresh_token(self, db: Session, token: str) -> Optional[RefreshToken]:
        return db.query(RefreshToken).filter(RefreshToken.token == token, RefreshToken.revoked == False, RefreshToken.expires_at > datetime.utcnow()).first()

    async def revoke_refresh_token(self, db: Session, token: str) -> Optional[RefreshToken]:
        db_token = db.query(RefreshToken).filter(RefreshToken.token == token).first()
        if db_token:
            db_token.revoked = True
            db.add(db_token)
            db.commit()
            db.refresh(db_token)
        return db_token

    async def revoke_all_user_refresh_tokens(self, db: Session, user_id: int) -> None:
        db.query(RefreshToken).filter(RefreshToken.user_id == user_id, RefreshToken.revoked == False).update({"revoked": True})
        db.commit()
