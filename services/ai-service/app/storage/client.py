import os
from typing import Optional, Dict, Any
from minio import Minio
from minio.error import S3Error
from app.core.config import settings
import logging

logger = logging.getLogger(__name__)

class MinioClient:
    """MinIO client wrapper for AI Service"""
    
    _instance: Optional['MinioClient'] = None
    _client: Optional[Minio] = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    def __init__(self):
        if self._client is None:
            self._client = Minio(
                f"{settings.MINIO_ENDPOINT}:{settings.MINIO_PORT}",
                access_key=settings.MINIO_ACCESS_KEY,
                secret_key=settings.MINIO_SECRET_KEY,
                secure=settings.MINIO_SECURE
            )
            self._ensure_buckets()
            logger.info("MinIO client initialized")
    
    def _ensure_buckets(self):
        """Ensure all required buckets exist"""
        buckets = [
            settings.MINIO_BUCKET_MODELS,
            settings.MINIO_BUCKET_DATASETS,
            settings.MINIO_BUCKET_AVATARS,
            settings.MINIO_BUCKET_IMAGES,
            settings.MINIO_BUCKET_DOCUMENTS,
            settings.MINIO_BUCKET_VIDEOS,
            settings.MINIO_BUCKET_AUDIO,
            settings.MINIO_BUCKET_BACKUPS,
            settings.MINIO_BUCKET_LOGS,
            settings.MINIO_BUCKET_TEMP,
        ]
        
        for bucket in buckets:
            try:
                if not self._client.bucket_exists(bucket):
                    self._client.make_bucket(bucket)
                    logger.info(f"Bucket created: {bucket}")
            except S3Error as e:
                logger.error(f"Failed to create bucket {bucket}: {e}")
    
    @property
    def client(self) -> Minio:
        """Get the MinIO client instance"""
        return self._client
    
    def get_bucket(self, bucket_key: str) -> str:
        """Get bucket name from key"""
        bucket_map = {
            'models': settings.MINIO_BUCKET_MODELS,
            'datasets': settings.MINIO_BUCKET_DATASETS,
            'avatars': settings.MINIO_BUCKET_AVATARS,
            'images': settings.MINIO_BUCKET_IMAGES,
            'documents': settings.MINIO_BUCKET_DOCUMENTS,
            'videos': settings.MINIO_BUCKET_VIDEOS,
            'audio': settings.MINIO_BUCKET_AUDIO,
            'backups': settings.MINIO_BUCKET_BACKUPS,
            'logs': settings.MINIO_BUCKET_LOGS,
            'temp': settings.MINIO_BUCKET_TEMP,
        }
        return bucket_map.get(bucket_key, bucket_key)
    
    def upload_file(self, bucket: str, file_path: str, object_name: Optional[str] = None, metadata: Optional[Dict[str, str]] = None) -> Dict[str, Any]:
        """Upload a file to MinIO"""
        bucket_name = self.get_bucket(bucket)
        object_name = object_name or os.path.basename(file_path)
        
        try:
            result = self._client.fput_object(
                bucket_name,
                object_name,
                file_path,
                metadata=metadata or {}
            )
            logger.info(f"File uploaded: {bucket_name}/{object_name}")
            return {
                'bucket': bucket_name,
                'object_name': object_name,
                'etag': result.etag,
                'size': result.size,
            }
        except S3Error as e:
            logger.error(f"Failed to upload file: {e}")
            raise
    
    def upload_buffer(self, bucket: str, data: bytes, object_name: str, content_type: str = 'application/octet-stream', metadata: Optional[Dict[str, str]] = None) -> Dict[str, Any]:
        """Upload bytes to MinIO"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            result = self._client.put_object(
                bucket_name,
                object_name,
                data,
                len(data),
                content_type=content_type,
                metadata=metadata or {}
            )
            logger.info(f"Buffer uploaded: {bucket_name}/{object_name}")
            return {
                'bucket': bucket_name,
                'object_name': object_name,
                'etag': result.etag,
                'size': result.size,
            }
        except S3Error as e:
            logger.error(f"Failed to upload buffer: {e}")
            raise
    
    def download_file(self, bucket: str, object_name: str, file_path: Optional[str] = None) -> str:
        """Download a file from MinIO"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            if file_path is None:
                file_path = f"/tmp/{object_name}"
            
            self._client.fget_object(bucket_name, object_name, file_path)
            logger.info(f"File downloaded: {bucket_name}/{object_name}")
            return file_path
        except S3Error as e:
            logger.error(f"Failed to download file: {e}")
            raise
    
    def download_buffer(self, bucket: str, object_name: str) -> bytes:
        """Download a file as bytes"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            data = self._client.get_object(bucket_name, object_name)
            content = data.read()
            data.close()
            data.release_conn()
            logger.info(f"Buffer downloaded: {bucket_name}/{object_name}")
            return content
        except S3Error as e:
            logger.error(f"Failed to download buffer: {e}")
            raise
    
    def delete_file(self, bucket: str, object_name: str) -> bool:
        """Delete a file from MinIO"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            self._client.remove_object(bucket_name, object_name)
            logger.info(f"File deleted: {bucket_name}/{object_name}")
            return True
        except S3Error as e:
            logger.error(f"Failed to delete file: {e}")
            return False
    
    def list_files(self, bucket: str, prefix: Optional[str] = None) -> list:
        """List files in a bucket"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            objects = self._client.list_objects(bucket_name, prefix=prefix, recursive=True)
            files = []
            for obj in objects:
                files.append({
                    'name': obj.object_name,
                    'size': obj.size,
                    'etag': obj.etag,
                    'last_modified': obj.last_modified,
                })
            logger.info(f"Listed files in {bucket_name}: {len(files)} files")
            return files
        except S3Error as e:
            logger.error(f"Failed to list files: {e}")
            raise
    
    def file_exists(self, bucket: str, object_name: str) -> bool:
        """Check if a file exists"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            self._client.stat_object(bucket_name, object_name)
            return True
        except S3Error:
            return False
    
    def get_presigned_url(self, bucket: str, object_name: str, expires: int = 3600) -> str:
        """Get a presigned URL for a file"""
        bucket_name = self.get_bucket(bucket)
        
        try:
            url = self._client.presigned_get_object(bucket_name, object_name, expires)
            logger.info(f"Presigned URL generated for: {bucket_name}/{object_name}")
            return url
        except S3Error as e:
            logger.error(f"Failed to generate presigned URL: {e}")
            raise


def get_minio_client() -> MinioClient:
    """Get the MinIO client instance"""
    return MinioClient()