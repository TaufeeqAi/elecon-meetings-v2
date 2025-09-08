from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional

from app.repositories.device_repository import DeviceRepository
from app.schemas.device import DeviceCreate, DeviceInDB, DeviceUpdate

class DeviceService:
    def __init__(self, db: AsyncSession, device_repository: DeviceRepository):
        self.device_repository = device_repository
        self.db = db

    async def register_device(self, device_in: DeviceCreate) -> DeviceInDB:
        device = await self.device_repository.create_device(self.db, device_in)
        return DeviceInDB(**device.dict())

    async def get_devices_by_user_id(self, user_id: int) -> List[DeviceInDB]:
        devices = await self.device_repository.get_devices_by_user_id(self.db, user_id)
        return [DeviceInDB(**device.dict()) for device in devices]

    async def get_device_by_device_id(self, device_id: str) -> Optional[DeviceInDB]:
        device = await self.device_repository.get_device_by_device_id(self.db, device_id)
        if device:
            return DeviceInDB(**device.dict())
        return None

    async def update_device(self, device_id: str, device_update: DeviceUpdate) -> Optional[DeviceInDB]:
        updated_device = await self.device_repository.update_device(self.db, device_id, device_update)
        if updated_device:
            return DeviceInDB(**updated_device.dict())
        return None

    async def unregister_device(self, device_id: str) -> bool:
        return await self.device_repository.delete_device(self.db, device_id)