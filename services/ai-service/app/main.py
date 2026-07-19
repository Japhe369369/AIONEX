from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api import router

app = FastAPI(
    title="AIONEX AI Service",
    version="1.0.0",
    description="AIONEX AI Service - Intelligent API for Cross-Platform Ecosystem",
    docs_url="/api/docs",
    redoc_url="/api/redoc",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(router, prefix="/api/v1")

@app.get("/")
async def home():
    return {
        "service": "AIONEX AI",
        "version": "1.0.0",
        "status": "running",
        "docs": "/api/docs"
    }

@app.get("/health")
async def health():
    return {
        "status": "healthy",
        "service": "AIONEX AI",
        "version": "1.0.0"
    }
