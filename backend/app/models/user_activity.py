from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, JSON
from sqlalchemy.orm import relationship
from datetime import datetime
from app.database.base import Base

class UserActivity(Base):
    __tablename__ = "user_activity"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    activity_type = Column(String, nullable=False) # e.g., 'login', 'meeting_created', 'file_uploaded'
    details = Column(JSON, nullable=True) # JSON field for additional context
    timestamp = Column(DateTime, default=datetime.utcnow)

    user = relationship("User")
