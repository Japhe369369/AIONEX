"""
Base model for AIONEX AI Service database models.
"""

from sqlalchemy import Column, DateTime, String, func
from sqlalchemy.ext.declarative import declared_attr
from datetime import datetime
from .connection import Base

class TimestampMixin:
    """Mixin for created_at and updated_at timestamps."""

    @declared_attr
    def created_at(cls):
        return Column(DateTime, server_default=func.now(), nullable=False)

    @declared_attr
    def updated_at(cls):
        return Column(DateTime, server_default=func.now(), onupdate=func.now(), nullable=False)

class BaseModel(Base, TimestampMixin):
    """Base model class with common columns."""

    __abstract__ = True

    @declared_attr
    def id(cls):
        from sqlalchemy import Column, String
        import uuid
        return Column(String, primary_key=True, default=lambda: str(uuid.uuid4()))

    def to_dict(self) -> dict:
        """Convert model to dictionary."""
        return {
            column.name: getattr(self, column.name)
            for column in self.__table__.columns
        }

    def to_json(self) -> dict:
        """Convert model to JSON-serializable dictionary."""
        result = {}
        for column in self.__table__.columns:
            value = getattr(self, column.name)
            if isinstance(value, datetime):
                value = value.isoformat()
            result[column.name] = value
        return result

    def __repr__(self):
        return f"<{self.__class__.__name__} id={self.id}>"
