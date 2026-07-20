\"\"\"
Prediction model for AIONEX AI Service.
\"\"\"

from sqlalchemy import Column, String, JSON, Float, Integer, ForeignKey
from sqlalchemy.orm import relationship
from ..database import BaseModel

class Prediction(BaseModel):
    \"\"\"Prediction model.\"\"\"

    __tablename__ = "predictions"

    model_id = Column(String(36), ForeignKey("ai_models.id"), nullable=False)
    user_id = Column(String(36), ForeignKey("users.id"), nullable=False)
    input_data = Column(JSON, nullable=False)
    output_data = Column(JSON)
    confidence = Column(Float)
    processing_time_ms = Column(Integer)
    status = Column(String(50), default="pending")

    # Relationships
    model = relationship("AIModel", back_populates="predictions")
    user = relationship("User", back_populates="predictions")

    def __repr__(self):
        return f"<Prediction {self.id} for model {self.model_id}>"
