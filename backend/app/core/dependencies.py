from typing import AsyncGenerator
from fastapi import Depends
from sqlalchemy.ext.asyncio import AsyncSession

from app.database.session import AsyncSessionLocal
from app.repositories.user_repository import UserRepository
from app.repositories.dashboard_repository import DashboardRepository
from app.repositories.activity_repository import UserActivityRepository
from app.repositories.device_repository import DeviceRepository
from app.repositories.preferences_repository import UserPreferencesRepository
from app.services.implementations.user_service_impl import UserServiceImpl
from app.services.implementations.jwt_auth_service import JWTAuthService
from app.services.implementations.biometric_service import BiometricService
from app.services.implementations.dashboard_service import DashboardService
from app.services.implementations.stats_service import StatsService
from app.services.implementations.device_service import DeviceService
from app.services.implementations.preferences_service import UserPreferencesService
from app.services.interfaces.user_service import IUserService
from app.services.interfaces.auth_service import IAuthService

async def get_db() -> AsyncGenerator[AsyncSession, None]:
    async with AsyncSessionLocal() as session:
        yield session

# Repository dependencies
def get_user_repository(db: AsyncSession = Depends(get_db)) -> UserRepository:
    return UserRepository(db)

def get_dashboard_repository(db: AsyncSession = Depends(get_db)) -> DashboardRepository:
    return DashboardRepository(db)

def get_activity_repository(db: AsyncSession = Depends(get_db)) -> UserActivityRepository:
    return UserActivityRepository(db)

def get_device_repository(db: AsyncSession = Depends(get_db)) -> DeviceRepository:
    return DeviceRepository(db)

def get_preferences_repository(db: AsyncSession = Depends(get_db)) -> UserPreferencesRepository:
    return UserPreferencesRepository(db)

# Service dependencies
def get_user_service(
    user_repository: UserRepository = Depends(get_user_repository),
) -> IUserService:
    return UserServiceImpl(user_repository)

def get_jwt_auth_service(
    db: AsyncSession = Depends(get_db),
) -> IAuthService:
    return JWTAuthService(db)

def get_biometric_service(
    db: AsyncSession = Depends(get_db),
    user_repository: UserRepository = Depends(get_user_repository)
) -> BiometricService:
    return BiometricService(db, user_repository)

def get_dashboard_service(
    db: AsyncSession = Depends(get_db),
    dashboard_repository: DashboardRepository = Depends(get_dashboard_repository),
    activity_repository: UserActivityRepository = Depends(get_activity_repository)
) -> DashboardService:
    return DashboardService(db, dashboard_repository, activity_repository)

def get_stats_service(
    db: AsyncSession = Depends(get_db),
    dashboard_repository: DashboardRepository = Depends(get_dashboard_repository)
) -> StatsService:
    return StatsService(db, dashboard_repository)

def get_device_service(
    db: AsyncSession = Depends(get_db),
    device_repository: DeviceRepository = Depends(get_device_repository)
) -> DeviceService:
    return DeviceService(db, device_repository)

def get_preferences_service(
    db: AsyncSession = Depends(get_db),
    preferences_repository: UserPreferencesRepository = Depends(get_preferences_repository)
) -> UserPreferencesService:
    return UserPreferencesService(db, preferences_repository)