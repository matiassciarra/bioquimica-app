import os
import sys
from sqlalchemy import create_engine, text

# Get DATABASE_URL from Railway env
database_url = os.environ.get("DATABASE_URL")

if not database_url:
    print("Error: No DATABASE_URL found. Are you running this on Railway?")
    sys.exit(1)

# Fix postgres:// to postgresql:// if needed
if database_url.startswith("postgres://"):
    database_url = database_url.replace("postgres://", "postgresql://", 1)

print(f"Connecting to database...")

try:
    engine = create_engine(database_url)
    
    # Read the SQL file
    sql_path = os.path.join(os.path.dirname(__file__), '..', 'data', 'backup.sql')
    
    print(f"Reading SQL file from {sql_path}...")
    with open(sql_path, 'r', encoding='utf-8') as f:
        sql_commands = f.read()
    
    print("Executing SQL commands...")
    with engine.connect() as conn:
        # Create table first just in case
        conn.execute(text('''
            CREATE TABLE IF NOT EXISTS nomenclador_febico (
                id SERIAL PRIMARY KEY,
                code VARCHAR NOT NULL UNIQUE,
                name VARCHAR NOT NULL,
                ub_units FLOAT NOT NULL,
                category VARCHAR,
                preanalytical_instructions VARCHAR,
                aliases VARCHAR[],
                is_active BOOLEAN DEFAULT true
            );
        '''))
        # Clear existing to avoid duplicates
        conn.execute(text("TRUNCATE TABLE nomenclador_febico RESTART IDENTITY;"))
        
        # Run inserts one by one to avoid syntax errors from pg_dump headers
        inserts_count = 0
        for line in sql_commands.split(';'):
            line = line.strip()
            if line.startswith('INSERT INTO'):
                conn.execute(text(line))
                inserts_count += 1
                
        conn.commit()
    
    print(f"Database restoration successful! {inserts_count} practices have been loaded.")
    
except Exception as e:
    print(f"Error restoring database: {e}")
    sys.exit(1)
