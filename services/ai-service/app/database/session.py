"""
Database session management for AIONEX AI Service.
"""

from contextlib import contextmanager
from sqlalchemy.orm import Session
from .connection import SessionLocal, engine, Base

def get_session() -> Session:
    """
    Get a new database session.
    """
    return SessionLocal()

@contextmanager
def session_scope():
    """
    Context manager for database sessions.
    """
    session = SessionLocal()
    try:
        yield session
        session.commit()
    except Exception:
        session.rollback()
        raise
    finally:
        session.close()

def init_db():
    """
    Initialize database tables.
    """
    Base.metadata.create_all(bind=engine)

def drop_db():
    """
    Drop all database tables.
    """
    Base.metadata.drop_all(bind=engine)

def get_db_session():
    """
    Dependency for FastAPI to get a database session.
    """
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
