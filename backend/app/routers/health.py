from fastapi import APIRouter
from ..db import db_healthcheck

router = APIRouter(tags=["health"])

@router.get("/", summary="Root")
def root():
    return {"status": "ok", "docs": "/docs"}

@router.get("/healthz", summary="App health")
def healthz():
    return {"status": "ok"}

@router.get("/health/db", summary="Database health")
def health_db():
    ok = db_healthcheck()
    return {"database": "ok" if ok else "error"}
