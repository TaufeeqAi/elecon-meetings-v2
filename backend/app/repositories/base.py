from abc import ABC, abstractmethod
from typing import Generic, TypeVar
from sqlalchemy.orm import Session

ModelType = TypeVar("ModelType")

class BaseRepository(ABC, Generic[ModelType]):
    @abstractmethod
    def create(self, db: Session, obj_in: ModelType) -> ModelType:
        pass
