# app/api/models.py
from fastapi import APIRouter, HTTPException, UploadFile, File, Form
from typing import Optional, Dict, Any
from pydantic import BaseModel
from app.models.serving import ModelServing
from app.models.loaders import ModelLoader
from app.storage.upload import upload_model

router = APIRouter()
model_serving = ModelServing()
model_loader = ModelLoader()

class PredictionRequest(BaseModel):
    model_name: str
    version: Optional[str] = 'latest'
    input_data: Dict[str, Any]

@router.post('/predict')
async def predict(request: PredictionRequest):
    result = model_serving.predict(
        request.model_name,
        request.input_data,
        request.version
    )
    if 'error' in result:
        raise HTTPException(status_code=404, detail=result['error'])
    return result

@router.get('')
async def list_models():
    return {
        'success': True,
        'data': model_serving.list_available_models()
    }

@router.get('/{model_name}')
async def get_model_info(model_name: str, version: Optional[str] = 'latest'):
    info = model_serving.get_model_info(model_name, version)
    if 'error' in info:
        raise HTTPException(status_code=404, detail=info['error'])
    return {
        'success': True,
        'data': info
    }

@router.post('/upload')
async def upload_new_model(
    file: UploadFile = File(...),
    model_name: str = Form(...),
    version: str = Form('1.0.0'),
    framework: str = Form('tensorflow'),
    metadata: Optional[str] = Form(None)
):
    try:
        meta_data = {}
        if metadata:
            import json
            meta_data = json.loads(metadata)

        result = await upload_model(
            bucket='models',
            file=file,
            model_name=model_name,
            model_version=version,
            framework=framework,
            metadata=meta_data
        )

        model_metadata = {
            'name': model_name,
            'version': version,
            'framework': framework,
            'created_at': result.get('created_at', ''),
            'metadata': meta_data
        }

        import json
        from io import BytesIO
        minio_client = model_loader.minio_client.client
        metadata_json = json.dumps(model_metadata, indent=2)
        metadata_stream = BytesIO(metadata_json.encode('utf-8'))

        minio_client.put_object(
            'models',
            f'{model_name}/{version}/metadata.json',
            metadata_stream,
            len(metadata_json),
            content_type='application/json'
        )

        return {
            'success': True,
            'message': f'Model {model_name} v{version} uploaded successfully',
            'data': result
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.delete('/{model_name}/{version}')
async def delete_model(model_name: str, version: str):
    try:
        minio_client = model_loader.minio_client.client
        prefix = f'{model_name}/{version}/'

        objects = list(minio_client.list_objects('models', prefix=prefix, recursive=True))
        for obj in objects:
            if obj.object_name:
                minio_client.remove_object('models', obj.object_name)

        minio_client.remove_object('models', prefix.rstrip('/'))

        return {
            'success': True,
            'message': f'Model {model_name} v{version} deleted successfully'
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
