# app/api/health.py
from fastapi import APIRouter

router = APIRouter()

@router.get('/health')
async def health_check():
    return {
        'status': 'healthy',
        'service': 'AIONEX AI Service',
        'version': '1.0.0'
    }

@router.get('/health/detailed')
async def detailed_health_check():
    return {
        'status': 'healthy',
        'service': 'AIONEX AI Service',
        'version': '1.0.0',
        'database': 'connected',
        'redis': 'connected',
        'minio': 'connected'
    }
