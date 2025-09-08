import uuid
import enum
from datetime import datetime, timezone
from sqlalchemy import Column, String, Enum as SQLAlchemyEnum, DateTime, ForeignKey
from sqlalchemy.orm import relationship
from sqlalchemy.dialects.postgresql import UUID
from app.models.base import Base
from sqlalchemy.sql import func

class MeetingStatus(str, enum.Enum):
    PENDING = "pending"
    PROCESSING = "processing"
    COMPLETED = "completed"
    FAILED = "failed"

class Meeting(Base):
    __tablename__ = "meetings"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    title = Column(String, index=True, nullable=False)
    status = Column(SQLAlchemyEnum(MeetingStatus), nullable=False, default=MeetingStatus.PENDING)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())
    owner_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    
    # Defines the relationship to the user who owns the meeting (one-to-many)
    owner = relationship("User", back_populates="meetings")
    
    # Defines the many-to-many relationship with attendees
    attendees = relationship("User", secondary=meeting_attendees, back_populates="attended_meetings")