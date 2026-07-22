from minio import Minio
from app.core.config import settings
import os
import logging

logger = logging.getLogger(__name__)

def get_minio_client():
    """Get MinIO client instance"""
    try:
        client = Minio(
            endpoint=f"{settings.MINIO_ENDPOINT}:{settings.MINIO_PORT}",
            access_key=settings.MINIO_ACCESS_KEY,
            secret_key=settings.MINIO_SECRET_KEY,
            secure=settings.MINIO_SECURE
        )
        logger.info("MinIO client created successfully")
        return client
    except Exception as e:
        logger.error(f"Failed to create MinIO client: {e}")
        raise

def ensure_bucket_exists(bucket_name: str):
    """Ensure a bucket exists, create if it doesn't"""
    client = get_minio_client()
    if not client.bucket_exists(bucket_name):
        client.make_bucket(bucket_name)
        logger.info(f"Bucket '{bucket_name}' created")
    return client

def upload_file(bucket_name: str, file_path: str, object_name: str = None):
    """Upload a file to MinIO"""
    client = ensure_bucket_exists(bucket_name)
    if object_name is None:
        object_name = os.path.basename(file_path)
    
    with open(file_path, 'rb') as file:
        client.put_object(
            bucket_name,
            object_name,
            file,
            length=-1,
            part_size=10*1024*1024
        )
    logger.info(f"File '{file_path}' uploaded to '{bucket_name}/{object_name}'")
    return object_name

def download_file(bucket_name: str, object_name: str, file_path: str):
    """Download a file from MinIO"""
    client = get_minio_client()
    client.fget_object(bucket_name, object_name, file_path)
    logger.info(f"File '{bucket_name}/{object_name}' downloaded to '{file_path}'")
    return file_path

def delete_file(bucket_name: str, object_name: str):
    """Delete a file from MinIO"""
    client = get_minio_client()
    client.remove_object(bucket_name, object_name)
    logger.info(f"File '{bucket_name}/{object_name}' deleted")
    return True

def list_files(bucket_name: str, prefix: str = ""):
    """List files in a bucket"""
    client = get_minio_client()
    objects = client.list_objects(bucket_name, prefix=prefix, recursive=True)
    return [obj.object_name for obj in objects]
