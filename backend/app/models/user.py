import enum
from sqlalchemy import Column, Integer, String, Enum, Boolean
from sqlalchemy.orm import relationship
from app.database.base import Base

class UserRole(str, enum.Enum):
    ATTENDEE = "attendee"
    MANAGER = "manager"

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    email = Column(String, unique=True, index=True, nullable=False)
    hashed_password = Column(String, nullable=False)
    full_name = Column(String, nullable=True)
    is_active = Column(Boolean, default=True)
    is_verified = Column(Boolean, default=False)
    role = Column(Enum(UserRole), default=UserRole.ATTENDEE)

    refresh_tokens = relationship("RefreshToken", back_populates="user")
    devices = relationship("Device", back_populates="user")
    preferences = relationship("UserPreferences", back_populates="user", uselist=False)
    dashboard_stats = relationship("DashboardStats", back_populates="user")
    user_activity = relationship("UserActivity", back_populates="user")
    quick_actions = relationship("QuickAction", back_populates="user")
