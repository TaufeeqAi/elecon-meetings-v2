from fastapi import APIRouter
from app.api.v1 import auth, preferences, devices, biometric, dashboard, stats, websocket

api_router = APIRouter()
api_router.include_router(auth.router, prefix="/auth", tags=["auth"])
api_router.include_router(preferences.router, prefix="/preferences", tags=["preferences"])
api_router.include_router(devices.router, prefix="/devices", tags=["devices"])
api_router.include_router(biometric.router, prefix="/biometric", tags=["biometric"])
api_router.include_router(dashboard.router, prefix="/dashboard", tags=["dashboard"])
api_router.include_router(stats.router, prefix="/stats", tags=["stats"])
api_router.include_router(websocket.router, prefix="/ws", tags=["websocket"])
