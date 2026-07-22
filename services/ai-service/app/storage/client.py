from minio import Minio
from app.core.config import settings
import logging

logger = logging.getLogger(__name__)

class MinioClient:
    _instance = None
    
    @classmethod
    def get_instance(cls):
        if cls._instance is None:
            cls._instance = Minio(
                endpoint=f"{settings.MINIO_ENDPOINT}:{settings.MINIO_PORT}",
                access_key=settings.MINIO_ACCESS_KEY,
                secret_key=settings.MINIO_SECRET_KEY,
                secure=settings.MINIO_SECURE
            )
            logger.info("MinIO client singleton created")
        return cls._instance
    
    @classmethod
    def reset(cls):
        cls._instance = None
        logger.info("MinIO client reset")

def get_minio_client():
    """Get MinIO client instance (convenience function)"""
    return MinioClient.get_instance()
