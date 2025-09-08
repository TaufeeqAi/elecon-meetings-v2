from typing import List, Optional

from sqlalchemy.orm import Session
from app.models.device import Device
from app.schemas.device import DeviceCreate, DeviceUpdate

class DeviceRepository:
    async def create_device(self, db: Session, device_in: DeviceCreate) -> Device:
        db_device = Device(**device_in.dict())
        db.add(db_device)
        db.commit()
        db.refresh(db_device)
        return db_device

    async def get_devices_by_user_id(self, db: Session, user_id: int) -> List[Device]:
        return db.query(Device).filter(Device.user_id == user_id).all()

    async def get_device_by_device_id(self, db: Session, device_id: str) -> Optional[Device]:
        return db.query(Device).filter(Device.device_id == device_id).first()

    async def update_device(self, db: Session, device_id: str, device_update: DeviceUpdate) -> Optional[Device]:
        db_device = db.query(Device).filter(Device.device_id == device_id).first()
        if not db_device:
            return None
        update_data = device_update.dict(exclude_unset=True)
        for key, value in update_data.items():
            setattr(db_device, key, value)
        db.add(db_device)
        db.commit()
        db.refresh(db_device)
        return db_device

    async def delete_device(self, db: Session, device_id: str) -> bool:
        db_device = db.query(Device).filter(Device.device_id == device_id).first()
        if not db_device:
            return False
        db.delete(db_device)
        db.commit()
        return True
