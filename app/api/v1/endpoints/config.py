from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.api import deps
from app.models.config import LabConfig
from app.schemas.config import LabConfig as LabConfigSchema, LabConfigUpdate
from app.core.config import settings

router = APIRouter()

@router.get("/", response_model=LabConfigSchema)
def read_config(db: Session = Depends(deps.get_db)):
    config = db.query(LabConfig).first()
    if not config:
        # Create default config based on env vars
        config = LabConfig(
            ub_monetary_value=settings.DEFAULT_UB_VALUE,
            fixed_extraction_ub=settings.DEFAULT_FIXED_EXTRACTION_UB,
            lab_name=settings.LAB_NAME,
            lab_mp=settings.LAB_MP
        )
        db.add(config)
        db.commit()
        db.refresh(config)
    return config

@router.put("/", response_model=LabConfigSchema)
def update_config(
    config_in: LabConfigUpdate,
    db: Session = Depends(deps.get_db)
):
    config = db.query(LabConfig).first()
    if not config:
        raise HTTPException(status_code=404, detail="Config not initialized. GET /config first.")
    
    update_data = config_in.model_dump(exclude_unset=True)
    for field, value in update_data.items():
        setattr(config, field, value)
        
    db.add(config)
    db.commit()
    db.refresh(config)
    return config
