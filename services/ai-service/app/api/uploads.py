# app/api/uploads.py
from fastapi import APIRouter

router = APIRouter()

@router.post('/upload')
async def upload_file():
    return {'message': 'Upload endpoint'}
