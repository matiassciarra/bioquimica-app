from fastapi import APIRouter
from app.api.v1.endpoints import nomenclador, config

api_router = APIRouter()
api_router.include_router(nomenclador.router, prefix="/nomenclador", tags=["nomenclador"])
api_router.include_router(config.router, prefix="/config", tags=["config"])
