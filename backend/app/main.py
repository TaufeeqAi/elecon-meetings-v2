from fastapi import FastAPI
from app.api.v1.router import api_router
from app.core.config import settings
import logging
from contextlib import asynccontextmanager
from sqlalchemy.ext.asyncio import create_async_engine
from sqlalchemy import text
from dotenv import load_dotenv

# Import ALL your models here so SQLAlchemy can resolve relationships
from app.models import Base  # This should import all models

load_dotenv()

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Define the async context manager for app lifespan
@asynccontextmanager
async def lifespan(app: FastAPI):
    """
    Handles startup and shutdown events for the application.
    - On startup: Creates all database tables if they don't exist.
    """
    logger.info("=== APPLICATION STARTUP ===")
    logger.info("Creating database tables...")
    
    engine = None
    try:
        # Create engine
        engine = create_async_engine(str(settings.ASYNC_DATABASE_URL), echo=True)
        logger.info(f"Database URL: {settings.ASYNC_DATABASE_URL}")
        
        # Test connection and create tables
        async with engine.begin() as conn:
            logger.info("Database connection successful!")
            
            # Create all tables
            await conn.run_sync(Base.metadata.create_all)
            logger.info("Tables creation command executed.")
            
            # Check what tables were created
            result = await conn.execute(
                text("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public'")
            )
            created_tables = [row[0] for row in result.fetchall()]
            logger.info(f"Tables in database: {created_tables}")
            
        logger.info("✅ Database tables created successfully.")
        
    except Exception as e:
        logger.error(f"❌ Failed to create database tables: {e}")
        logger.error(f"Error type: {type(e).__name__}")
        # Re-raise the exception to prevent the app from starting with a broken DB
        raise e
    finally:
        if engine:
            await engine.dispose()
        
    logger.info("=== APPLICATION STARTUP COMPLETE ===")
    yield
    
    # On shutdown
    logger.info("=== APPLICATION SHUTDOWN ===")

app = FastAPI(
    title=settings.PROJECT_NAME,
    openapi_url=f"{settings.API_V1_STR}/openapi.json",
    lifespan=lifespan
)

app.include_router(api_router, prefix=settings.API_V1_STR)

@app.get("/")
def read_root():
    return {"message": "Welcome to Elecon Meetings API"}