from fastapi import APIRouter
from . import health, ai, chat

router = APIRouter()
router.include_router(health.router, tags=["Health"])
router.include_router(ai.router, prefix="/ai", tags=["AI"])
router.include_router(chat.router, prefix="/chat", tags=["Chat"])

__all__ = ["router"]
