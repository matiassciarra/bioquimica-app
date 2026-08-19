from pydantic_settings import BaseSettings, SettingsConfigDict
from typing import Optional

class Settings(BaseSettings):
    PROJECT_NAME: str = "Bioquimica API"
    VERSION: str = "1.0.0"
    API_V1_STR: str = "/api/v1"
    
    # Database
    POSTGRES_USER: str = "postgres"
    POSTGRES_PASSWORD: str = "password"
    POSTGRES_SERVER: str = "localhost"
    POSTGRES_PORT: str = "5432"
    POSTGRES_DB: str = "bioquimica"
    DATABASE_URL: Optional[str] = None
    
    # Lab config defaults
    DEFAULT_UB_VALUE: float = 1660.00
    DEFAULT_FIXED_EXTRACTION_UB: float = 6.00
    LAB_NAME: str = "Laboratorio de Análisis Dra. Rebeca Ranalli"
    LAB_MP: str = "MP 3888"

    model_config = SettingsConfigDict(env_file=".env", case_sensitive=True)

settings = Settings()
