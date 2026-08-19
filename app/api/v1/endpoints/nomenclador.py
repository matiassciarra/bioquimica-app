from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from typing import List, Any

from app.api import deps
from app.models.nomenclador import NomencladorFebico
from app.schemas.nomenclador import Nomenclador, NomencladorCreate, NomencladorUpdate, NomencladorSearchResponse
from app.services.nomenclador_service import NomencladorService

router = APIRouter()

@router.get("/", response_model=List[Nomenclador])
def read_nomenclador(
    db: Session = Depends(deps.get_db),
    skip: int = 0,
    limit: int = 100,
):
    items = db.query(NomencladorFebico).offset(skip).limit(limit).all()
    return items

@router.get("/search", response_model=List[NomencladorSearchResponse])
def search_nomenclador(
    q: str,
    threshold: float = Query(0.3, ge=0.0, le=1.0),
    db: Session = Depends(deps.get_db),
):
    if not q or len(q) < 2:
        return []
    items = NomencladorService.search_fuzzy(db, query=q, threshold=threshold)
    return items

@router.post("/", response_model=Nomenclador)
def create_practice(
    practice_in: NomencladorCreate,
    db: Session = Depends(deps.get_db)
):
    db_obj = NomencladorFebico(**practice_in.model_dump())
    db.add(db_obj)
    db.commit()
    db.refresh(db_obj)
    return db_obj

@router.get("/{id}", response_model=Nomenclador)
def read_practice(
    id: int,
    db: Session = Depends(deps.get_db)
):
    db_obj = db.query(NomencladorFebico).filter(NomencladorFebico.id == id).first()
    if not db_obj:
        raise HTTPException(status_code=404, detail="Practice not found")
    return db_obj
