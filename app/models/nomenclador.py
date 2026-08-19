from sqlalchemy import Column, Integer, String, Numeric, Boolean, Text, Index
from sqlalchemy.dialects.postgresql import ARRAY, JSONB
from app.core.database import Base

class NomencladorFebico(Base):
    __tablename__ = "nomenclador_febico"

    id = Column(Integer, primary_key=True, index=True)
    code = Column(String, index=True, unique=True, nullable=False)
    name = Column(String, nullable=False)
    ub_units = Column(Numeric(10, 2), nullable=False)
    category = Column(String, nullable=True)
    preanalytical_instructions = Column(Text, nullable=True)
    aliases = Column(ARRAY(String), nullable=True)
    is_active = Column(Boolean, default=True)

    # GIN index for pg_trgm fuzzy searching on name
    __table_args__ = (
        Index('ix_nomenclador_name_trgm', name, postgresql_using='gin', postgresql_ops={'name': 'gin_trgm_ops'}),
    )
