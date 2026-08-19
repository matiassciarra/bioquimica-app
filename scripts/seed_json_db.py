import os
import sys
import json

# Add root directory to Python path
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app.core.database import SessionLocal, engine, Base
from app.models.nomenclador import NomencladorFebico

def seed_db():
    print("Starting JSON database seed...")
    
    # Ensure tables exist
    print("Ensuring tables exist...")
    Base.metadata.create_all(bind=engine)
    
    json_path = os.path.join(os.path.dirname(__file__), '..', 'data', 'all_practices.json')
    
    try:
        # PowerShell redirects output in UTF-16 LE by default
        with open(json_path, 'r', encoding='utf-16') as f:
            data = json.load(f)
            
        print(f"Loaded {len(data)} practices from JSON.")
        
        db = SessionLocal()
        
        # Check if already populated
        existing = db.query(NomencladorFebico).count()
        if existing > 0:
            print(f"Database already has {existing} records. Clearing table...")
            db.query(NomencladorFebico).delete()
            db.commit()
            
        print("Inserting records...")
        for item in data:
            # Clean up potential nulls
            if item.get('aliases') is None:
                item['aliases'] = []
            
            db_obj = NomencladorFebico(**item)
            db.add(db_obj)
            
        db.commit()
        print("Successfully seeded the database!")
        
    except Exception as e:
        print(f"Error seeding database: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)

if __name__ == "__main__":
    seed_db()
