"""SQLAlchemy ORM model for the maintenance_records table."""

import enum
import uuid
from datetime import datetime

from sqlalchemy import (
    DateTime,
    Float,
    ForeignKey,
    JSON,
    String,
    Text,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.database import Base


class MaintenanceType(str, enum.Enum):
    """Types of maintenance activities."""

    PREVENTIVE = "Preventive"
    BREAKDOWN = "Breakdown"
    INSPECTION = "Inspection"
    OVERHAUL = "Overhaul"


class MaintenanceRecordStatus(str, enum.Enum):
    """Status of maintenance activity."""

    SCHEDULED = "Scheduled"
    IN_PROGRESS = "In Progress"
    COMPLETED = "Completed"
    CANCELLED = "Cancelled"


class MaintenanceRecord(Base):
    """Represents a maintenance activity logged for a machine."""

    __tablename__ = "maintenance_records"

    # ── Identity ──────────────────────────────────────────────────────
    id: Mapped[str] = mapped_column(
        String(36),
        primary_key=True,
        default=lambda: str(uuid.uuid4()),
    )
    machine_id: Mapped[str] = mapped_column(
        String(36),
        ForeignKey("machines.id", ondelete="CASCADE"),
        nullable=False,
        index=True,
    )

    # ── Record Details ────────────────────────────────────────────────
    title: Mapped[str] = mapped_column(String(255), nullable=False)
    maintenance_type: Mapped[str] = mapped_column(
        String(50),
        default=MaintenanceType.PREVENTIVE.value,
        nullable=False,
    )
    description: Mapped[str | None] = mapped_column(Text)
    root_cause: Mapped[str | None] = mapped_column(Text)
    technician_name: Mapped[str | None] = mapped_column(String(255))
    downtime_hours: Mapped[float | None] = mapped_column(Float, default=0.0)
    cost: Mapped[float | None] = mapped_column(Float, default=0.0)
    status: Mapped[str] = mapped_column(
        String(50),
        default=MaintenanceRecordStatus.COMPLETED.value,
        nullable=False,
    )

    # ── Replaced Parts, Photos & Paperless Verification ──────────────
    parts_replaced: Mapped[list | None] = mapped_column(JSON, default=list)
    lubrication_type: Mapped[str | None] = mapped_column(String(100), nullable=True)
    technician_signature: Mapped[str | None] = mapped_column(Text, nullable=True)
    photo_urls: Mapped[list | None] = mapped_column(JSON, default=list, nullable=True)
    notes: Mapped[str | None] = mapped_column(Text)

    # ── Dates & Timestamps ────────────────────────────────────────────
    performed_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=func.now(),
        nullable=False,
    )
    created_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=func.now(),
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=func.now(),
        onupdate=func.now(),
    )

    # ── Relationship ──────────────────────────────────────────────────
    machine: Mapped["Machine"] = relationship("Machine", back_populates="maintenance_records")

    def __repr__(self) -> str:
        return f"<MaintenanceRecord {self.title} ({self.maintenance_type})>"
