from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.middleware.trustedhost import TrustedHostMiddleware
from app.core.config import settings
from app.api import router
from app.database import init_db, check_db_connection

# Initialize database
init_db()

# Test database connection
if check_db_connection():
    print("✅ Database connection successful!")
else:
    print("⚠️ Database connection failed!")

app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    description="AIONEX AI Service - Intelligent API for Cross-Platform Ecosystem",
    docs_url="/api/docs",
    redoc_url="/api/redoc",
    openapi_url="/api/openapi.json",
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOWED_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Trusted host middleware
app.add_middleware(
    TrustedHostMiddleware,
    allowed_hosts=settings.ALLOWED_HOSTS,
)

# Include routers
app.include_router(router, prefix="/api/v1")

@app.get("/")
async def home():
    """Welcome endpoint."""
    return {
        "service": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "status": "running",
        "docs": "/api/docs"
    }

@app.get("/health")
async def health():
    """Health check endpoint."""
    db_status = "healthy" if check_db_connection() else "unhealthy"
    return {
        "status": "healthy",
        "service": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "database": db_status
    }
