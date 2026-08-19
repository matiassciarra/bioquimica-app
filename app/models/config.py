from sqlalchemy import Column, Integer, String, Numeric
from app.core.database import Base

class LabConfig(Base):
    __tablename__ = "lab_config"

    id = Column(Integer, primary_key=True, index=True)
    ub_monetary_value = Column(Numeric(10, 2), nullable=False)
    fixed_extraction_ub = Column(Numeric(10, 2), nullable=False)
    lab_name = Column(String, nullable=False)
    lab_mp = Column(String, nullable=False)
