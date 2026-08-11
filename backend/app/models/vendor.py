import uuid
from datetime import datetime

from sqlalchemy import String, Text, DateTime
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.database import Base


class Vendor(Base):
    """SQLAlchemy model for Industrial Equipment & Spare Parts Suppliers."""

    __tablename__ = "vendors"

    id: Mapped[str] = mapped_column(
        String(36), primary_key=True, default=lambda: str(uuid.uuid4())
    )
    name: Mapped[str] = mapped_column(String(255), nullable=False, index=True)
    phone: Mapped[str | None] = mapped_column(String(50), nullable=True)
    email: Mapped[str | None] = mapped_column(String(255), nullable=True)
    address: Mapped[str | None] = mapped_column(Text, nullable=True)
    gst_number: Mapped[str | None] = mapped_column(String(50), nullable=True)
    emergency_contact: Mapped[str | None] = mapped_column(String(100), nullable=True)
    products_supplied: Mapped[str | None] = mapped_column(Text, nullable=True)
    machines_supported: Mapped[str | None] = mapped_column(Text, nullable=True)
    warranty_notes: Mapped[str | None] = mapped_column(Text, nullable=True)
    purchase_notes: Mapped[str | None] = mapped_column(Text, nullable=True)

    created_at: Mapped[datetime] = mapped_column(
        DateTime, default=datetime.utcnow, nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False
    )

    # Relationships
    machines: Mapped[list["Machine"]] = relationship("Machine", back_populates="vendor")
    spare_parts: Mapped[list["SparePart"]] = relationship("SparePart", back_populates="vendor")
