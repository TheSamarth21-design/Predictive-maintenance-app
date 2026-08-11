"""SQLAlchemy ORM model for the spare_parts table."""

import uuid
from datetime import datetime

from sqlalchemy import (
    DateTime,
    Float,
    ForeignKey,
    Integer,
    JSON,
    String,
    Text,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.database import Base


class SparePart(Base):
    """Represents a spare part item in the factory warehouse/store."""

    __tablename__ = "spare_parts"

    # ── Identity ──────────────────────────────────────────────────────
    id: Mapped[str] = mapped_column(
        String(36),
        primary_key=True,
        default=lambda: str(uuid.uuid4()),
    )
    part_number: Mapped[str] = mapped_column(
        String(100), unique=True, nullable=False, index=True
    )
    name: Mapped[str] = mapped_column(String(255), nullable=False)
    category: Mapped[str | None] = mapped_column(String(100))

    # ── Stock & Unit ──────────────────────────────────────────────────
    quantity_in_stock: Mapped[int] = mapped_column(Integer, default=0, nullable=False)
    min_stock_level: Mapped[int] = mapped_column(Integer, default=1, nullable=False)
    unit_of_measure: Mapped[str] = mapped_column(String(50), default="Pcs")
    storage_location: Mapped[str | None] = mapped_column(String(255))
    unit_cost: Mapped[float | None] = mapped_column(Float, default=0.0)

    # ── Supplier / Vendor ─────────────────────────────────────────────
    supplier_name: Mapped[str | None] = mapped_column(String(255))
    supplier_contact: Mapped[str | None] = mapped_column(String(255))
    vendor_id: Mapped[str | None] = mapped_column(String(36), ForeignKey("vendors.id", ondelete="SET NULL"), nullable=True)

    # ── Compatible Machines & Alternatives ───────────────────────────
    compatible_machine_ids: Mapped[list | None] = mapped_column(JSON, default=list)
    alternative_part_ids: Mapped[list | None] = mapped_column(JSON, default=list)
    rack_location: Mapped[str | None] = mapped_column(String(100), nullable=True)

    vendor: Mapped["Vendor | None"] = relationship("Vendor", back_populates="spare_parts")

    # ── Descriptive ───────────────────────────────────────────────────
    specification: Mapped[str | None] = mapped_column(Text)
    notes: Mapped[str | None] = mapped_column(Text)
    image_url: Mapped[str | None] = mapped_column(String(1024))

    # ── Timestamps ────────────────────────────────────────────────────
    created_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=func.now(),
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=func.now(),
        onupdate=func.now(),
    )

    def __repr__(self) -> str:
        return f"<SparePart {self.part_number} — {self.name}>"
