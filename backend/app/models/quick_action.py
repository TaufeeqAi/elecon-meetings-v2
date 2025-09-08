from sqlalchemy import Column, Integer, String, ForeignKey, JSON
from sqlalchemy.orm import relationship
from app.database.base import Base

class QuickAction(Base):
    __tablename__ = "quick_actions"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    name = Column(String, nullable=False)
    action_type = Column(String, nullable=False) # e.g., 'create_meeting', 'upload_file', 'view_dashboard'
    configuration = Column(JSON, nullable=True) # JSON field for action-specific settings
    order = Column(Integer, default=0)

    user = relationship("User")
