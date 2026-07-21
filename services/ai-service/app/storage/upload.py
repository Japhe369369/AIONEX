import os
import json
from typing import Optional, Dict, Any, BinaryIO, Union
from fastapi import UploadFile, File, HTTPException
from app.storage.client import get_minio_client
import logging

logger = logging.getLogger(__name__)

async def upload_file(
    bucket: str,
    file: UploadFile,
    object_name: Optional[str] = None,
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    """
    Upload a file from FastAPI UploadFile
    
    Args:
        bucket: Bucket name (avatars, documents, images, etc.)
        file: FastAPI UploadFile object
        object_name: Custom object name (optional)
        metadata: Additional metadata
    
    Returns:
        Dict with upload result
    """
    client = get_minio_client()
    bucket_name = client.get_bucket(bucket)
    
    # Use original filename if no custom name provided
    if object_name is None:
        object_name = file.filename or 'unknown'
    
    # Read file content
    content = await file.read()
    
    # Prepare metadata
    meta_data = metadata or {}
    meta_data['content-type'] = file.content_type or 'application/octet-stream'
    meta_data['original-filename'] = file.filename or 'unknown'
    
    try:
        # Upload to MinIO
        result = client.upload_buffer(
            bucket= bucket,
            data=content,
            object_name=object_name,
            content_type=file.content_type or 'application/octet-stream',
            metadata=meta_data
        )
        
        # Generate presigned URL
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"File uploaded successfully: {bucket_name}/{object_name}")
        
        return {
            'success': True,
            'bucket': bucket_name,
            'object_name': object_name,
            'size': len(content),
            'content_type': file.content_type,
            'url': url,
            'metadata': meta_data,
            'message': 'File uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Failed to upload file: {e}")
        raise HTTPException(status_code=500, detail=f"Failed to upload file: {str(e)}")
    finally:
        await file.close()


async def upload_buffer(
    bucket: str,
    data: Union[bytes, BinaryIO],
    object_name: str,
    content_type: str = 'application/octet-stream',
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    """
    Upload bytes or file-like object to MinIO
    
    Args:
        bucket: Bucket name
        data: Bytes or file-like object
        object_name: Object name in MinIO
        content_type: MIME type
        metadata: Additional metadata
    
    Returns:
        Dict with upload result
    """
    client = get_minio_client()
    
    # If data is file-like object, read it
    if hasattr(data, 'read'):
        content = data.read()
    else:
        content = data
    
    try:
        result = client.upload_buffer(
            bucket=bucket,
            data=content,
            object_name=object_name,
            content_type=content_type,
            metadata=metadata or {}
        )
        
        # Generate presigned URL
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"Buffer uploaded successfully: {bucket}/{object_name}")
        
        return {
            'success': True,
            'bucket': client.get_bucket(bucket),
            'object_name': object_name,
            'size': len(content),
            'content_type': content_type,
            'url': url,
            'metadata': metadata or {},
            'message': 'File uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Failed to upload buffer: {e}")
        raise HTTPException(status_code=500, detail=f"Failed to upload buffer: {str(e)}")


async def upload_model(
    bucket: str = 'models',
    file: UploadFile = File(...),
    model_name: Optional[str] = None,
    model_version: Optional[str] = None,
    framework: Optional[str] = None,
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    """
    Upload an AI model file
    
    Args:
        bucket: Bucket name (default: models)
        file: FastAPI UploadFile object
        model_name: Name of the model
        model_version: Version of the model
        framework: Framework used (tensorflow, pytorch, etc.)
        metadata: Additional metadata
    
    Returns:
        Dict with upload result
    """
    # Prepare metadata
    meta_data = metadata or {}
    if model_name:
        meta_data['model_name'] = model_name
    if model_version:
        meta_data['model_version'] = model_version
    if framework:
        meta_data['framework'] = framework
    
    # Generate object name
    if model_name and model_version:
        object_name = f"{model_name}/{model_version}/{file.filename}"
    elif model_name:
        object_name = f"{model_name}/{file.filename}"
    else:
        object_name = file.filename or 'model'
    
    return await upload_file(bucket, file, object_name, meta_data)


def upload_model_sync(
    bucket: str = 'models',
    file_path: str = '',
    object_name: Optional[str] = None,
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    """
    Upload an AI model file synchronously
    
    Args:
        bucket: Bucket name (default: models)
        file_path: Local file path
        object_name: Custom object name (optional)
        metadata: Additional metadata
    
    Returns:
        Dict with upload result
    """
    client = get_minio_client()
    
    if object_name is None:
        object_name = os.path.basename(file_path)
    
    try:
        result = client.upload_file(
            bucket=bucket,
            file_path=file_path,
            object_name=object_name,
            metadata=metadata or {}
        )
        
        # Generate presigned URL
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"Model uploaded successfully: {bucket}/{object_name}")
        
        return {
            'success': True,
            'bucket': client.get_bucket(bucket),
            'object_name': object_name,
            'size': os.path.getsize(file_path),
            'url': url,
            'metadata': metadata or {},
            'message': 'Model uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Failed to upload model: {e}")
        raise