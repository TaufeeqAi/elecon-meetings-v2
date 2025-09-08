from fastapi import APIRouter, Depends, HTTPException, status
from typing import List

from app.api.dependencies import get_current_user
from app.core.dependencies import get_device_service  # Add this import
from app.schemas.device import DeviceInDB, DeviceCreate, DeviceUpdate
from app.services.implementations.device_service import DeviceService
from app.schemas.user import UserInDB

router = APIRouter()

@router.post("/", response_model=DeviceInDB, status_code=status.HTTP_201_CREATED)
async def register_device(
    device_in: DeviceCreate,
    current_user: UserInDB = Depends(get_current_user),
    device_service: DeviceService = Depends(get_device_service)  # Fixed
):
    if device_in.user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to register device for this user")
    return await device_service.register_device(device_in)

@router.get("/{user_id}", response_model=List[DeviceInDB])
async def get_user_devices(
    user_id: int,
    current_user: UserInDB = Depends(get_current_user),
    device_service: DeviceService = Depends(get_device_service)  # Fixed
):
    if user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to view devices for this user")
    devices = await device_service.get_devices_by_user_id(user_id)
    return devices

@router.put("/{device_id}", response_model=DeviceInDB)
async def update_device(
    device_id: str,
    device_update: DeviceUpdate,
    current_user: UserInDB = Depends(get_current_user),
    device_service: DeviceService = Depends(get_device_service)  # Fixed
):
    device = await device_service.get_device_by_device_id(device_id)
    if not device:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Device not found")
    if device.user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to update this device")
    updated_device = await device_service.update_device(device_id, device_update)
    return updated_device

@router.delete("/{device_id}", status_code=status.HTTP_204_NO_CONTENT)
async def unregister_device(
    device_id: str,
    current_user: UserInDB = Depends(get_current_user),
    device_service: DeviceService = Depends(get_device_service)  # Fixed
):
    device = await device_service.get_device_by_device_id(device_id)
    if not device:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Device not found")
    if device.user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to unregister this device")
    success = await device_service.unregister_device(device_id)
    if not success:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Device not found")
    return