from pydantic import BaseModel
from typing import Optional, List

class NomencladorBase(BaseModel):
    code: str
    name: str
    ub_units: float
    category: Optional[str] = None
    preanalytical_instructions: Optional[str] = None
    aliases: Optional[List[str]] = []
    is_active: bool = True

class NomencladorCreate(NomencladorBase):
    pass

class NomencladorUpdate(BaseModel):
    name: Optional[str] = None
    ub_units: Optional[float] = None
    category: Optional[str] = None
    preanalytical_instructions: Optional[str] = None
    aliases: Optional[List[str]] = None
    is_active: Optional[bool] = None

class NomencladorInDBBase(NomencladorBase):
    id: int

    class Config:
        from_attributes = True

class Nomenclador(NomencladorInDBBase):
    pass

class NomencladorSearchResponse(Nomenclador):
    similarity: float
