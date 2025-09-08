from fastapi import APIRouter, Depends, HTTPException, status
from typing import List

from app.schemas.dashboard import DashboardData, QuickActionCreate, QuickActionInDB
from app.services.implementations.dashboard_service import DashboardService
from app.api.dependencies import get_current_user
from app.core.dependencies import get_dashboard_service  # Add this import
from app.schemas.user import UserInDB

router = APIRouter()

@router.get("/", response_model=DashboardData)
async def get_user_dashboard(
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    dashboard_service: DashboardService = Depends(get_dashboard_service)  # Fixed
):
    return await dashboard_service.get_dashboard_data(current_user.id, current_user.role)

@router.post("/quick-actions", response_model=QuickActionInDB, status_code=status.HTTP_201_CREATED)
async def create_quick_action(
    action_in: QuickActionCreate,
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    dashboard_service: DashboardService = Depends(get_dashboard_service)  # Fixed
):
    if action_in.user_id != current_user.id:
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Not authorized to create quick action for this user")
    return await dashboard_service.create_quick_action(action_in)

@router.get("/quick-actions", response_model=List[QuickActionInDB])
async def get_quick_actions(
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    dashboard_service: DashboardService = Depends(get_dashboard_service)  # Fixed
):
    return await dashboard_service.get_quick_actions_by_user_id(current_user.id)

@router.delete("/quick-actions/{action_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_quick_action(
    action_id: int,
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    dashboard_service: DashboardService = Depends(get_dashboard_service)  # Fixed
):
    success = await dashboard_service.delete_quick_action(action_id, current_user.id)
    if not success:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Quick action not found or not authorized")
    return