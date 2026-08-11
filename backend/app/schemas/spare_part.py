"""Pydantic schemas for Spare Part API request/response validation."""

from datetime import datetime
from pydantic import BaseModel, ConfigDict, Field


class SparePartBase(BaseModel):
    """Base fields for a spare part item."""

    part_number: str = Field(..., max_length=100, description="Unique part SKU / catalog number")
    name: str = Field(..., max_length=255, description="Part name")
    category: str | None = None
    quantity_in_stock: int = Field(0, ge=0)
    min_stock_level: int = Field(1, ge=0)
    unit_of_measure: str = "Pcs"
    storage_location: str | None = None
    unit_cost: float | None = 0.0
    supplier_name: str | None = None
    supplier_contact: str | None = None
    compatible_machine_ids: list[str] | None = Field(default_factory=list)
    specification: str | None = None
    notes: str | None = None
    image_url: str | None = None


class SparePartCreate(SparePartBase):
    """Schema for creating a spare part."""

    pass


class SparePartUpdate(BaseModel):
    """Schema for updating a spare part."""

    part_number: str | None = None
    name: str | None = None
    category: str | None = None
    quantity_in_stock: int | None = None
    min_stock_level: int | None = None
    unit_of_measure: str | None = None
    storage_location: str | None = None
    unit_cost: float | None = None
    supplier_name: str | None = None
    supplier_contact: str | None = None
    compatible_machine_ids: list[str] | None = None
    specification: str | None = None
    notes: str | None = None
    image_url: str | None = None


class SparePartRead(SparePartBase):
    """Schema for reading a spare part."""

    model_config = ConfigDict(from_attributes=True)

    id: str
    is_low_stock: bool = False
    created_at: datetime
    updated_at: datetime


class SparePartListResponse(BaseModel):
    """List response wrapper for spare parts."""

    count: int
    low_stock_count: int = 0
    spare_parts: list[SparePartRead]
