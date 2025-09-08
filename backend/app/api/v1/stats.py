from fastapi import APIRouter, Depends, HTTPException, status
from typing import List, Dict, Any

from app.schemas.stats import RealtimeStat
from app.services.implementations.stats_service import StatsService
from app.api.dependencies import get_current_user
from app.core.dependencies import get_stats_service  # Add this import
from app.schemas.user import UserInDB

router = APIRouter()

@router.get("/realtime", response_model=List[RealtimeStat])
async def get_realtime_stats(
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    stats_service: StatsService = Depends(get_stats_service)  # Fixed
):
    # This endpoint would typically return a snapshot of current stats
    # Real-time updates would be handled via WebSockets
    return await stats_service.get_current_stats(current_user.id)

@router.get("/historical/{stat_name}", response_model=List[RealtimeStat])
async def get_historical_stats(
    stat_name: str,
    current_user: UserInDB = Depends(get_current_user),  # Fixed
    stats_service: StatsService = Depends(get_stats_service)  # Fixed
):
    return await stats_service.get_historical_stats(current_user.id, stat_name)