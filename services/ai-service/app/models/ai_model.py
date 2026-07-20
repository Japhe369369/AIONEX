\"\"\"
AI Model model for AIONEX AI Service.
\"\"\"

from sqlalchemy import Column, String, Float, JSON, Integer, Boolean, ForeignKey
from sqlalchemy.orm import relationship
from ..database import BaseModel

class AIModel(BaseModel):
    \"\"\"AI Model model.\"\"\"

    __tablename__ = "ai_models"

    name = Column(String(255), nullable=False)
    version = Column(String(50), nullable=False)
    description = Column(String(1000))
    type = Column(String(50), nullable=False)
    framework = Column(String(50))
    model_path = Column(String(500))
    config = Column(JSON)
    status = Column(String(50), default="inactive")
    accuracy = Column(Float)
    size_bytes = Column(Integer)
    created_by = Column(String(36), ForeignKey("users.id"))

    # Relationships
    creator = relationship("User")
    predictions = relationship("Prediction", back_populates="model", cascade="all, delete-orphan")

    def __repr__(self):
        return f"<AIModel {self.name} v{self.version}>"
