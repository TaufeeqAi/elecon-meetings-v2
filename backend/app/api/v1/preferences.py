from fastapi import APIRouter, Depends, HTTPException, status
from typing import List

from app.schemas.preferences import UserPreferencesInDB, UserPreferencesCreate, UserPreferencesUpdate
from app.services.implementations.preferences_service import UserPreferencesService
from app.core.dependencies import get_preferences_service  # Add this import
from app.schemas.user import UserInDB
from app.api.dependencies import get_current_user

router = APIRouter()

@router.post("/", response_model=UserPreferencesInDB, status_code=status.HTTP_201_CREATED)
async def create_user_preferences(
    preferences_in: UserPreferencesCreate,
    current_user: UserInDB = Depends(get_current_user),
    preferences_service: UserPreferencesService = Depends(get_preferences_service)  # Fixed
):
    if preferences_in.user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to create preferences for this user")
    return await preferences_service.create_preferences(preferences_in)

@router.get("/{user_id}", response_model=UserPreferencesInDB)
async def get_user_preferences(
    user_id: int,
    current_user: UserInDB = Depends(get_current_user),
    preferences_service: UserPreferencesService = Depends(get_preferences_service)  # Fixed
):
    if user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to view preferences for this user")
    preferences = await preferences_service.get_preferences_by_user_id(user_id)
    if not preferences:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="User preferences not found")
    return preferences

@router.put("/{user_id}", response_model=UserPreferencesInDB)
async def update_user_preferences(
    user_id: int,
    preferences_in: UserPreferencesUpdate,
    current_user: UserInDB = Depends(get_current_user),
    preferences_service: UserPreferencesService = Depends(get_preferences_service)  # Fixed
):
    if user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to update preferences for this user")
    updated_preferences = await preferences_service.update_preferences(user_id, preferences_in)
    if not updated_preferences:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="User preferences not found")
    return updated_preferences

@router.delete("/{user_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_user_preferences(
    user_id: int,
    current_user: UserInDB = Depends(get_current_user),
    preferences_service: UserPreferencesService = Depends(get_preferences_service)  # Fixed
):
    if user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to delete preferences for this user")
    success = await preferences_service.delete_preferences(user_id)
    if not success:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="User preferences not found")
    return