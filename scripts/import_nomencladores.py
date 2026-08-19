import os
import sys
import pandas as pd
import pdfplumber
import re
from sqlalchemy.orm import Session
from decimal import Decimal, InvalidOperation

# Add root directory to Python path
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app.core.database import SessionLocal
from app.models.nomenclador import NomencladorFebico

def clean_code(code_val):
    if not isinstance(code_val, str):
        code_val = str(code_val)
    # Remove any decimal ".0" if pandas read it as float
    if code_val.endswith(".0"):
        code_val = code_val[:-2]
    # Remove non-numeric chars except standard practice code formats
    code_val = re.sub(r'[^0-9]', '', code_val)
    return code_val.strip()

def clean_ub(ub_val):
    if not isinstance(ub_val, str):
        ub_val = str(ub_val)
    ub_val = ub_val.strip().replace(",", ".")
    # sometimes there are empty strings or invalid chars
    if not ub_val:
        return 0.0
    try:
        # Extract the first float match if there's garbage
        match = re.search(r'\d+(\.\d+)?', ub_val)
        if match:
            return float(match.group())
        return 0.0
    except ValueError:
        return 0.0

def upsert_practice(db: Session, code: str, name: str, ub_units: float):
    if not code or len(str(code)) < 3 or ub_units <= 0:
        return 0 # Skip invalid
        
    name_str = str(name).strip() if name else f"Práctica {code}"
    
    existing = db.query(NomencladorFebico).filter(NomencladorFebico.code == code).first()
    if existing:
        if name_str and name_str != 'nan':
            existing.name = name_str
        existing.ub_units = ub_units
        return 2 # Updated
    else:
        new_item = NomencladorFebico(
            code=code,
            name=name_str,
            ub_units=ub_units,
            is_active=True
        )
        db.add(new_item)
        return 1 # Inserted

def process_excel(filepath: str, db: Session):
    print(f"\n--- Procesando Excel: {filepath} ---")
    try:
        # Reading using xlrd engine because it's .xls
        df = pd.read_excel(filepath, engine='xlrd')
        # To be robust, we'll iterate through rows and look for code patterns in the first few columns
        inserted = 0
        updated = 0
        for index, row in df.iterrows():
            row_vals = row.astype(str).tolist()
            # Try to find a column with a code (at least 4 digits usually, e.g., 660041 or 140101)
            code = ""
            name = ""
            ub = 0.0
            
            # Simple heuristic: Col 0 or 1 is code, next is Name, then some columns away is UB
            for i, val in enumerate(row_vals):
                val_clean = clean_code(val)
                if len(val_clean) >= 4 and len(val_clean) <= 8 and val_clean.isdigit():
                    code = val_clean
                    # Next column is usually name
                    if i + 1 < len(row_vals) and row_vals[i+1] != 'nan':
                        name = row_vals[i+1]
                    # UB is usually a few columns later
                    for j in range(i+2, len(row_vals)):
                        if row_vals[j] != 'nan' and len(str(row_vals[j]).strip()) > 0:
                            # Might be UB if it's a number
                            test_ub = clean_ub(row_vals[j])
                            if test_ub > 0:
                                ub = test_ub
                                break
                    break # Found the code, stop checking cols in this row
            
            res = upsert_practice(db, code, name, ub)
            if res == 1: inserted += 1
            elif res == 2: updated += 1
            
        db.commit()
        print(f"Excel completado. Insertadas: {inserted}, Actualizadas: {updated}")
    except Exception as e:
        print(f"Error procesando Excel: {e}")

def process_pdf(filepath: str, db: Session):
    print(f"\n--- Procesando PDF: {filepath} ---")
    try:
        inserted = 0
        updated = 0
        with pdfplumber.open(filepath) as pdf:
            for i, page in enumerate(pdf.pages):
                tables = page.extract_tables()
                for table in tables:
                    for row in table:
                        if not row or len(row) < 4:
                            continue
                        
                        # Find the code column. Usually in index 0 or 1.
                        code = ""
                        name = ""
                        ub = 0.0
                        
                        for idx, cell in enumerate(row):
                            if not cell: continue
                            val_clean = clean_code(cell)
                            if len(val_clean) >= 4 and len(val_clean) <= 8 and val_clean.isdigit():
                                code = val_clean
                                # En el PDF de 2024: Index 1 = Code, Index 3 = Name, Index 5 = UB
                                # En otros podría ser diferente, intentaremos heurística
                                
                                # Si encontramos el código, buscar nombre
                                # Buscamos la siguiente celda con texto largo (nombre)
                                for n_idx in range(idx+1, len(row)):
                                    if row[n_idx] and len(row[n_idx].strip()) > 4:
                                        name = row[n_idx]
                                        
                                        # Y luego la siguiente celda con número (UB)
                                        for ub_idx in range(n_idx+1, min(n_idx+4, len(row))):
                                            if row[ub_idx]:
                                                test_ub = clean_ub(row[ub_idx])
                                                if test_ub > 0:
                                                    ub = test_ub
                                                    break
                                        break
                                break
                                
                        res = upsert_practice(db, code, name, ub)
                        if res == 1: inserted += 1
                        elif res == 2: updated += 1
        db.commit()
        print(f"PDF completado. Insertadas: {inserted}, Actualizadas: {updated}")
    except Exception as e:
        print(f"Error procesando PDF: {e}")

if __name__ == "__main__":
    db = SessionLocal()
    base_dir = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "nomencladores")
    
    try:
        # Orden de ejecución secuencial para garantizar la base de datos más reciente
        files = [
            os.path.join(base_dir, "N-B-U-P-M-O-version-2012.xls"),
            os.path.join(base_dir, "NBU-Version-2012-actualizacion-2016.pdf"),
            os.path.join(base_dir, "Anexo-11.2023-NBU-2012-16-Final-1.pdf"),
            os.path.join(base_dir, "Anexo-01.2024-NBU-2012-2016-final.pdf")
        ]
        
        for f in files:
            if os.path.exists(f):
                if f.endswith(".xls"):
                    process_excel(f, db)
                elif f.endswith(".pdf"):
                    process_pdf(f, db)
            else:
                print(f"Archivo no encontrado: {f}")
                
    finally:
        db.close()
        print("\nProceso de importación finalizado.")
