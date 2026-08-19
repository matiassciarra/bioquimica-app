import os
import sys

# Add root directory to Python path so 'app' can be imported
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from sqlalchemy import text
from app.core.database import engine, Base
from app.models.nomenclador import NomencladorFebico
from app.models.config import LabConfig

def init_db():
    print("Creating tables...")
    # First, make sure pg_trgm extension is created (needs superuser or privilege)
    with engine.connect() as conn:
        try:
            print("Activating pg_trgm extension...")
            conn.execute(text("CREATE EXTENSION IF NOT EXISTS pg_trgm;"))
            conn.commit()
            print("pg_trgm extension active.")
        except Exception as e:
            print(f"Warning: Could not create pg_trgm extension automatically: {e}")
            print("Ensure you have permissions or run 'CREATE EXTENSION IF NOT EXISTS pg_trgm;' manually.")
    
    # Create tables
    Base.metadata.create_all(bind=engine)
    print("Database tables created successfully.")

if __name__ == "__main__":
    init_db()
