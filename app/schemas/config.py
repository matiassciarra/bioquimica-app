from pydantic import BaseModel
from typing import Optional

class LabConfigBase(BaseModel):
    ub_monetary_value: float
    fixed_extraction_ub: float
    lab_name: str
    lab_mp: str

class LabConfigUpdate(BaseModel):
    ub_monetary_value: Optional[float] = None
    fixed_extraction_ub: Optional[float] = None
    lab_name: Optional[str] = None
    lab_mp: Optional[str] = None

class LabConfig(LabConfigBase):
    id: int

    class Config:
        from_attributes = True
