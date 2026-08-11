"""Pydantic schemas for Machine CRUD operations."""

from datetime import date, datetime
from typing import Any

from pydantic import BaseModel, ConfigDict, Field

from app.models.machine import MachineStatus


# ── Base ──────────────────────────────────────────────────────────────────────


class MachineBase(BaseModel):
    """Shared writable fields."""

    name: str = Field(..., min_length=1, max_length=255)
    machine_id: str = Field(..., min_length=1, max_length=100)
    machine_type: str = Field(..., min_length=1, max_length=100)
    manufacturer: str | None = Field(None, max_length=255)
    model: str | None = Field(None, max_length=255)
    serial_number: str | None = Field(None, max_length=255)
    installation_date: date | None = None
    plant: str | None = Field(None, max_length=255)
    department: str | None = Field(None, max_length=255)
    location: str | None = Field(None, max_length=255)
    capacity: str | None = Field(None, max_length=255)
    operating_hours: int | None = Field(0, ge=0)
    maintenance_frequency: str | None = Field(None, max_length=100)
    last_maintenance_date: date | None = None
    next_maintenance_date: date | None = None
    current_status: str = MachineStatus.OPERATIONAL.value
    description: str | None = None
    notes: str | None = None
    image_url: str | None = Field(None, max_length=1024)
    required_oil: str | None = Field(None, max_length=255)
    oil_capacity_liters: float | None = None
    oil_replacement_interval_hours: float | None = None
    greasing_interval_days: int | None = None
    vendor_id: str | None = None
    custom_specs: dict[str, Any] | None = Field(default_factory=dict)


# ── Create ────────────────────────────────────────────────────────────────────


class MachineCreate(MachineBase):
    """Schema for creating a new machine — all base fields required."""

    pass


# ── Update ────────────────────────────────────────────────────────────────────


class MachineUpdate(BaseModel):
    """Schema for partial updates — every field is optional."""

    name: str | None = Field(None, min_length=1, max_length=255)
    machine_id: str | None = Field(None, min_length=1, max_length=100)
    machine_type: str | None = Field(None, min_length=1, max_length=100)
    manufacturer: str | None = Field(None, max_length=255)
    model: str | None = Field(None, max_length=255)
    serial_number: str | None = Field(None, max_length=255)
    installation_date: date | None = None
    plant: str | None = Field(None, max_length=255)
    department: str | None = Field(None, max_length=255)
    location: str | None = Field(None, max_length=255)
    capacity: str | None = Field(None, max_length=255)
    operating_hours: int | None = Field(None, ge=0)
    maintenance_frequency: str | None = Field(None, max_length=100)
    last_maintenance_date: date | None = None
    next_maintenance_date: date | None = None
    current_status: str | None = None
    description: str | None = None
    notes: str | None = None
    image_url: str | None = Field(None, max_length=1024)
    required_oil: str | None = Field(None, max_length=255)
    oil_capacity_liters: float | None = None
    oil_replacement_interval_hours: float | None = None
    greasing_interval_days: int | None = None
    vendor_id: str | None = None
    custom_specs: dict[str, Any] | None = None


# ── Read ──────────────────────────────────────────────────────────────────────


class MachineRead(MachineBase):
    """Full machine representation returned from the API."""

    model_config = ConfigDict(from_attributes=True)

    id: str
    linked_documents_count: int = 0
    maintenance_count: int = 0
    qr_payload: str | None = None
    created_at: datetime
    updated_at: datetime


# ── List wrapper ──────────────────────────────────────────────────────────────


class MachineListResponse(BaseModel):
    """Wraps a list of machines with a total count."""

    count: int
    machines: list[MachineRead]
