# app/storage/upload.py
import os
import tempfile
from typing import Optional, Dict, Any, Union, BinaryIO
from fastapi import UploadFile, HTTPException
from app.storage.client import get_minio_client
import logging

logger = logging.getLogger(__name__)

async def upload_file(
    bucket: str,
    file: UploadFile,
    object_name: Optional[str] = None,
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    client = get_minio_client()
    
    if object_name is None:
        object_name = file.filename or 'unknown'
    
    content = await file.read()
    
    with tempfile.NamedTemporaryFile(delete=False, suffix='.tmp') as tmp_file:
        tmp_file.write(content)
        tmp_path = tmp_file.name
    
    try:
        result = client.upload_file(
            bucket=bucket,
            file_path=tmp_path,
            object_name=object_name,
            metadata=metadata or {}
        )
        
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"File uploaded: {bucket}/{object_name}")
        
        return {
            'success': True,
            'bucket': bucket,
            'object_name': object_name,
            'size': len(content),
            'url': url,
            'message': 'File uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Upload failed: {e}")
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        os.unlink(tmp_path)

async def upload_buffer(
    bucket: str,
    data: bytes,
    object_name: str,
    content_type: str = 'application/octet-stream',
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    client = get_minio_client()
    
    with tempfile.NamedTemporaryFile(delete=False, suffix='.tmp') as tmp_file:
        tmp_file.write(data)
        tmp_path = tmp_file.name
    
    try:
        result = client.upload_file(
            bucket=bucket,
            file_path=tmp_path,
            object_name=object_name,
            metadata=metadata or {}
        )
        
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"Buffer uploaded: {bucket}/{object_name}")
        
        return {
            'success': True,
            'bucket': bucket,
            'object_name': object_name,
            'size': len(data),
            'url': url,
            'message': 'Buffer uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Buffer upload failed: {e}")
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        os.unlink(tmp_path)

async def upload_model(
    bucket: str = 'models',
    file: UploadFile = None,
    model_name: Optional[str] = None,
    model_version: Optional[str] = None,
    framework: Optional[str] = None,
    metadata: Optional[Dict[str, str]] = None
) -> Dict[str, Any]:
    meta_data = metadata or {}
    if model_name:
        meta_data['model_name'] = model_name
    if model_version:
        meta_data['model_version'] = model_version
    if framework:
        meta_data['framework'] = framework
    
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
        
        url = client.get_presigned_url(bucket, object_name)
        
        logger.info(f"Model uploaded: {bucket}/{object_name}")
        
        return {
            'success': True,
            'bucket': bucket,
            'object_name': object_name,
            'size': os.path.getsize(file_path),
            'url': url,
            'metadata': metadata or {},
            'message': 'Model uploaded successfully'
        }
    except Exception as e:
        logger.error(f"Upload failed: {e}")
        raise
