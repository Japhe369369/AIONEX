import os
from typing import Optional, List
from pydantic_settings import BaseSettings
from pydantic import ConfigDict

class Settings(BaseSettings):
    # Application Configuration
    APP_NAME: str = "AIONEX AI Service"
    APP_VERSION: str = "1.0.0"
    APP_DESCRIPTION: str = "AI Model Management Service"
    
    # Server Configuration
    PORT: int = 5000
    ENVIRONMENT: str = "development"
    DEBUG: bool = True
    LOG_LEVEL: str = "INFO"
    
    # CORS Configuration
    ALLOWED_ORIGINS: List[str] = [
        "http://localhost:3000",
        "http://localhost:3001",
        "http://localhost:5173",
        "http://127.0.0.1:3000",
        "http://127.0.0.1:3001",
        "http://127.0.0.1:5173",
    ]
    
    # Allowed Hosts
    ALLOWED_HOSTS: List[str] = [
        "localhost",
        "127.0.0.1",
        "0.0.0.0",
    ]
    
    # Database Configuration
    DATABASE_URL: str = "postgresql://postgres:postgres@localhost:5432/aionex"
    
    # MinIO Configuration
    MINIO_ENDPOINT: str = "localhost"
    MINIO_PORT: int = 9000
    MINIO_ACCESS_KEY: str = "admin"
    MINIO_SECRET_KEY: str = "StrongPassword123"
    MINIO_SECURE: bool = False
    
    # MinIO Buckets
    MINIO_BUCKET_MODELS: str = "models"
    MINIO_BUCKET_DATASETS: str = "datasets"
    MINIO_BUCKET_AVATARS: str = "avatars"
    MINIO_BUCKET_IMAGES: str = "images"
    MINIO_BUCKET_DOCUMENTS: str = "documents"
    MINIO_BUCKET_VIDEOS: str = "videos"
    MINIO_BUCKET_AUDIO: str = "audio"
    MINIO_BUCKET_BACKUPS: str = "backups"
    MINIO_BUCKET_LOGS: str = "logs"
    MINIO_BUCKET_TEMP: str = "temp"
    
    # Default bucket
    MINIO_BUCKET: str = "models"
    
    # File Settings
    MINIO_MAX_FILE_SIZE: int = 100
    MINIO_URL_EXPIRY: int = 3600
    
    # AI Paths
    AI_MODEL_PATH: str = "./models"
    DATASET_PATH: str = "./datasets"
    MODEL_CACHE_SIZE: int = 5
    
    # API Keys (Optional)
    OPENAI_API_KEY: Optional[str] = None
    HUGGINGFACE_API_KEY: Optional[str] = None
    
    # Redis Configuration (Optional)
    REDIS_HOST: str = "localhost"
    REDIS_PORT: int = 6379
    REDIS_PASSWORD: Optional[str] = None
    REDIS_DB: int = 0
    
    model_config = ConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore"
    )

# Create settings instance
settings = Settings()

# MinIO client configuration
def get_minio_config():
    return {
        "endpoint": settings.MINIO_ENDPOINT,
        "port": settings.MINIO_PORT,
        "access_key": settings.MINIO_ACCESS_KEY,
        "secret_key": settings.MINIO_SECRET_KEY,
        "secure": settings.MINIO_SECURE,
        "buckets": {
            "models": settings.MINIO_BUCKET_MODELS,
            "datasets": settings.MINIO_BUCKET_DATASETS,
            "avatars": settings.MINIO_BUCKET_AVATARS,
            "images": settings.MINIO_BUCKET_IMAGES,
            "documents": settings.MINIO_BUCKET_DOCUMENTS,
            "videos": settings.MINIO_BUCKET_VIDEOS,
            "audio": settings.MINIO_BUCKET_AUDIO,
            "backups": settings.MINIO_BUCKET_BACKUPS,
            "logs": settings.MINIO_BUCKET_LOGS,
            "temp": settings.MINIO_BUCKET_TEMP,
        }
    }

# Redis configuration
def get_redis_config():
    return {
        "host": settings.REDIS_HOST,
        "port": settings.REDIS_PORT,
        "password": settings.REDIS_PASSWORD,
        "db": settings.REDIS_DB,
        "decode_responses": True
    }