from sqlalchemy.orm import Session
from sqlalchemy import text
from app.models.nomenclador import NomencladorFebico
from typing import List, Any

class NomencladorService:
    @staticmethod
    def search_fuzzy(db: Session, query: str, threshold: float = 0.3) -> List[Any]:
        # Uses pg_trgm similarity function on the name column
        # and strict ilike fallback for aliases just in case
        sql_query = text("""
            SELECT id, code, name, ub_units, category, preanalytical_instructions, aliases, is_active,
                   similarity(name, :query) AS sim
            FROM nomenclador_febico
            WHERE similarity(name, :query) > :threshold 
               OR code ILIKE :query_like
            ORDER BY sim DESC
            LIMIT 20
        """)
        
        result = db.execute(sql_query, {
            "query": query, 
            "threshold": threshold,
            "query_like": f"%{query}%"
        })
        
        items = []
        for row in result:
            items.append({
                "id": row.id,
                "code": row.code,
                "name": row.name,
                "ub_units": row.ub_units,
                "category": row.category,
                "preanalytical_instructions": row.preanalytical_instructions,
                "aliases": row.aliases,
                "is_active": row.is_active,
                "similarity": row.sim if row.sim is not None else 1.0 # fallback for code exact match
            })
        return items
