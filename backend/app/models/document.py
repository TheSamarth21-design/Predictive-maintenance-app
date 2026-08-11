"""SQLAlchemy ORM model for the documents (Knowledge Base) table."""

import enum
import uuid
from datetime import datetime

from sqlalchemy import (
    DateTime,
    ForeignKey,
    Integer,
    JSON,
    String,
    Text,
    func,
)
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.database import Base


class ProcessingStatus(str, enum.Enum):
    """Document processing pipeline status."""

    PENDING = "pending"
    PROCESSING = "processing"
    COMPLETED = "completed"
    FAILED = "failed"


class DocumentCategory(str, enum.Enum):
    """Auto-detected document categories for manufacturing."""

    PRODUCTION_REPORT = "Production Report"
    QUALITY_REPORT = "Quality Report"
    MAINTENANCE_LOG = "Maintenance Log"
    SOP = "Standard Operating Procedure"
    MATERIAL_TEST_CERTIFICATE = "Material Test Certificate"
    CHEMICAL_COMPOSITION = "Chemical Composition Report"
    HARDNESS_TEST = "Hardness Test Report"
    SAND_TESTING = "Sand Testing Report"
    FURNACE_LOG = "Furnace Log Sheet"
    MELTING_RECORD = "Melting Record"
    SHIFT_REPORT = "Shift Report"
    SAFETY_DOCUMENT = "Safety Document"
    PURCHASE_ORDER = "Purchase Order"
    VENDOR_DOCUMENT = "Vendor Document"
    CUSTOMER_SPECIFICATION = "Customer Specification"
    MACHINE_MANUAL = "Machine Manual"
    INSPECTION_REPORT = "Inspection Report"
    HEAT_TREATMENT = "Heat Treatment Report"
    DRAWING = "Engineering Drawing"
    GENERAL = "General Document"


class Document(Base):
    """Represents an uploaded document in the AI Knowledge Base."""

    __tablename__ = "documents"

    # ── Identity ──────────────────────────────────────────────────────
    id: Mapped[str] = mapped_column(
        String(36),
        primary_key=True,
        default=lambda: str(uuid.uuid4()),
    )
    machine_id: Mapped[str | None] = mapped_column(
        String(36),
        ForeignKey("machines.id", ondelete="SET NULL"),
        nullable=True,
        index=True,
    )

    # ── File Info ─────────────────────────────────────────────────────
    filename: Mapped[str] = mapped_column(String(500), nullable=False)
    file_type: Mapped[str] = mapped_column(String(50), nullable=False)
    file_size: Mapped[int] = mapped_column(Integer, nullable=False, default=0)
    storage_path: Mapped[str] = mapped_column(String(1024), nullable=False)
    mime_type: Mapped[str | None] = mapped_column(String(255))

    # ── AI Classification ─────────────────────────────────────────────
    document_category: Mapped[str] = mapped_column(
        String(100),
        default=DocumentCategory.GENERAL.value,
        nullable=False,
    )

    # ── AI Extracted Content ──────────────────────────────────────────
    extracted_text: Mapped[str | None] = mapped_column(Text)
    ai_summary: Mapped[str | None] = mapped_column(Text)
    ai_metadata: Mapped[dict | None] = mapped_column(JSON, default=dict)

    # ── Processing Status ─────────────────────────────────────────────
    processing_status: Mapped[str] = mapped_column(
        String(50),
        default=ProcessingStatus.PENDING.value,
        nullable=False,
    )
    error_message: Mapped[str | None] = mapped_column(Text)

    # ── Organization & Metadata ───────────────────────────────────────
    department: Mapped[str | None] = mapped_column(String(100), nullable=True)
    version: Mapped[str | None] = mapped_column(String(50), default="1.0", nullable=True)
    tags: Mapped[list | None] = mapped_column(JSON, default=list, nullable=True)
    status: Mapped[str | None] = mapped_column(String(50), default="Active", nullable=True)

    # ── Ownership ─────────────────────────────────────────────────────
    uploaded_by: Mapped[str] = mapped_column(
        String(255), default="System", nullable=False
    )

    # ── Relationships ─────────────────────────────────────────────────
    machine: Mapped["Machine | None"] = relationship("Machine", back_populates="documents")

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
        return f"<Document {self.filename} ({self.document_category})>"
