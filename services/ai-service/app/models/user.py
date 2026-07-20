\"\"\"
User model for AIONEX AI Service.
\"\"\"

from sqlalchemy import Column, String, Boolean, DateTime
from sqlalchemy.orm import relationship
from ..database import BaseModel
import bcrypt

class User(BaseModel):
    \"\"\"User model.\"\"\"

    __tablename__ = "users"

    email = Column(String(255), unique=True, nullable=False, index=True)
    password_hash = Column(String(255), nullable=False)
    first_name = Column(String(100))
    last_name = Column(String(100))
    phone = Column(String(50))
    avatar_url = Column(String(500))
    email_verified = Column(Boolean, default=False)
    phone_verified = Column(Boolean, default=False)
    two_factor_enabled = Column(Boolean, default=False)
    two_factor_secret = Column(String(255))
    status = Column(String(50), default="active")
    last_login = Column(DateTime)
    deleted_at = Column(DateTime)

    # Relationships
    sessions = relationship("Session", back_populates="user", cascade="all, delete-orphan")
    predictions = relationship("Prediction", back_populates="user", cascade="all, delete-orphan")

    def set_password(self, password: str) -> None:
        \"\"\"Hash and set password.\"\"\"
        salt = bcrypt.gensalt()
        self.password_hash = bcrypt.hashpw(password.encode('utf-8'), salt).decode('utf-8')

    def check_password(self, password: str) -> bool:
        \"\"\"Check if password is correct.\"\"\"
        return bcrypt.checkpw(
            password.encode('utf-8'),
            self.password_hash.encode('utf-8')
        )

    @property
    def full_name(self) -> str:
        \"\"\"Get full name.\"\"\"
        if self.first_name and self.last_name:
            return f"{self.first_name} {self.last_name}"
        return self.first_name or self.last_name or self.email

    def __repr__(self):
        return f"<User {self.email}>"
