# Bioquímica Backend API

Backend en FastAPI para gestión de prácticas bioquímicas, utilizando PostgreSQL y pg_trgm para búsqueda difusa (Fuzzy Search).

## Requisitos
- Python 3.10+
- Podman (o Docker) para la base de datos PostgreSQL

## Iniciar la Base de Datos con Podman

### Opción 1: Usando podman-compose
```bash
podman-compose up -d
```

### Opción 2: Usando podman puro (Windows PowerShell)
Si no tienes podman-compose, puedes levantar el contenedor directamente:
```powershell
podman run -d --name bioquimica_db -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=password -e POSTGRES_DB=bioquimica -p 5432:5432 postgres:16
```

## Configurar el Entorno Python
```powershell
python -m venv venv
.\venv\Scripts\activate
pip install -r requirements.txt
```

## Inicializar y Cargar Datos
```powershell
python scripts/init_db.py
python scripts/import_nomenclador.py
```

## Ejecutar el Servidor
```powershell
uvicorn app.main:app --reload
```
Abre tu navegador en `http://127.0.0.1:8000/docs` para ver la API interactiva.
