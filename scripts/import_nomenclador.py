import os
import sys
import json
from sqlalchemy.orm import Session

# Add root directory to Python path
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app.core.database import SessionLocal
from app.models.nomenclador import NomencladorFebico

def import_json(filepath: str, db: Session):
    print(f"Importing data from {filepath}...")
    with open(filepath, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    count = 0
    for item in data:
        # Check if exists
        existing = db.query(NomencladorFebico).filter(NomencladorFebico.code == item["code"]).first()
        if not existing:
            new_item = NomencladorFebico(**item)
            db.add(new_item)
            count += 1
        else:
            print(f"Skipping existing code: {item['code']}")
            
    db.commit()
    print(f"Successfully imported {count} practices.")

if __name__ == "__main__":
    db = SessionLocal()
    default_seed = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "seed_febico_sample.json")
    try:
        import_json(default_seed, db)
    finally:
        db.close()
