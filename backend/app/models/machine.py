"""SQLAlchemy ORM model for the machines table."""

import enum
import uuid
from datetime import date, datetime

from sqlalchemy import (
    Date,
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


class MachineStatus(str, enum.Enum):
    """Allowed operational statuses for a machine."""

    OPERATIONAL = "Operational"
    UNDER_MAINTENANCE = "Under Maintenance"
    OFFLINE = "Offline"


class Machine(Base):
    """Represents a manufacturing machine in the foundry inventory."""

    __tablename__ = "machines"

    # ── Identity ──────────────────────────────────────────────────────
    id: Mapped[str] = mapped_column(
        String(36),
        primary_key=True,
        default=lambda: str(uuid.uuid4()),
    )
    name: Mapped[str] = mapped_column(String(255), nullable=False)
    machine_id: Mapped[str] = mapped_column(
        String(100), unique=True, nullable=False, index=True
    )

    # ── Classification ────────────────────────────────────────────────
    machine_type: Mapped[str] = mapped_column(String(100), nullable=False)
    manufacturer: Mapped[str | None] = mapped_column(String(255))
    model: Mapped[str | None] = mapped_column(String(255))
    serial_number: Mapped[str | None] = mapped_column(String(255))

    # ── Location ──────────────────────────────────────────────────────
    plant: Mapped[str | None] = mapped_column(String(255))
    department: Mapped[str | None] = mapped_column(String(255))
    location: Mapped[str | None] = mapped_column(String(255))

    # ── Operations ────────────────────────────────────────────────────
    installation_date: Mapped[date | None] = mapped_column(Date)
    capacity: Mapped[str | None] = mapped_column(String(255))
    operating_hours: Mapped[int | None] = mapped_column(Integer, default=0)

    # ── Maintenance ───────────────────────────────────────────────────
    maintenance_frequency: Mapped[str | None] = mapped_column(String(100))
    last_maintenance_date: Mapped[date | None] = mapped_column(Date)
    next_maintenance_date: Mapped[date | None] = mapped_column(Date)

    # ── Status ────────────────────────────────────────────────────────
    current_status: Mapped[str] = mapped_column(
        String(50),
        default=MachineStatus.OPERATIONAL.value,
        nullable=False,
    )

    # ── Descriptive ───────────────────────────────────────────────────
    description: Mapped[str | None] = mapped_column(Text)
    notes: Mapped[str | None] = mapped_column(Text)
    image_url: Mapped[str | None] = mapped_column(String(1024))

    # ── Lubrication & Vendor ──────────────────────────────────────────
    required_oil: Mapped[str | None] = mapped_column(String(255), nullable=True)
    oil_capacity_liters: Mapped[float | None] = mapped_column(Float, nullable=True)
    oil_replacement_interval_hours: Mapped[float | None] = mapped_column(Float, nullable=True)
    greasing_interval_days: Mapped[int | None] = mapped_column(Integer, nullable=True)

    vendor_id: Mapped[str | None] = mapped_column(String(36), ForeignKey("vendors.id", ondelete="SET NULL"), nullable=True)

    # ── Extensibility (Phase 2: IoT specs, custom params) ────────────
    custom_specs: Mapped[dict | None] = mapped_column(JSON, default=dict)

    # ── Relationships ─────────────────────────────────────────────────
    vendor: Mapped["Vendor | None"] = relationship("Vendor", back_populates="machines")
    maintenance_records: Mapped[list["MaintenanceRecord"]] = relationship(
        "MaintenanceRecord", back_populates="machine", cascade="all, delete-orphan"
    )
    documents: Mapped[list["Document"]] = relationship(
        "Document", back_populates="machine"
    )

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
        return f"<Machine {self.machine_id} — {self.name}>"
