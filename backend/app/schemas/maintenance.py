"""Pydantic schemas for Maintenance Record API request/response validation."""

from datetime import datetime
from pydantic import BaseModel, ConfigDict, Field


class MaintenanceRecordBase(BaseModel):
    """Base fields for a maintenance record."""

    title: str = Field(..., max_length=255, description="Title of the maintenance task")
    maintenance_type: str = Field("Preventive", description="Preventive, Breakdown, Inspection, Overhaul")
    description: str | None = None
    root_cause: str | None = None
    technician_name: str | None = None
    downtime_hours: float | None = 0.0
    cost: float | None = 0.0
    status: str = Field("Completed", description="Scheduled, In Progress, Completed, Cancelled")
    parts_replaced: list[dict | str] | None = Field(default_factory=list)
    notes: str | None = None
    performed_at: datetime | None = None


class MaintenanceRecordCreate(MaintenanceRecordBase):
    """Schema for creating a maintenance record."""

    machine_id: str = Field(..., description="UUID of target machine")


class MaintenanceRecordUpdate(BaseModel):
    """Schema for updating an existing maintenance record."""

    title: str | None = None
    maintenance_type: str | None = None
    description: str | None = None
    root_cause: str | None = None
    technician_name: str | None = None
    downtime_hours: float | None = None
    cost: float | None = None
    status: str | None = None
    parts_replaced: list[dict | str] | None = None
    notes: str | None = None
    performed_at: datetime | None = None


class MaintenanceRecordRead(MaintenanceRecordBase):
    """Schema for reading a maintenance record."""

    model_config = ConfigDict(from_attributes=True)

    id: str
    machine_id: str
    performed_at: datetime
    created_at: datetime
    updated_at: datetime


class MaintenanceRecordListResponse(BaseModel):
    """Paginated or counted response wrapper for maintenance records."""

    count: int
    records: list[MaintenanceRecordRead]
