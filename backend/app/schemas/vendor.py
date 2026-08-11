from datetime import datetime
from pydantic import BaseModel, Field


class VendorBase(BaseModel):
    name: str = Field(..., description="Vendor company name")
    phone: str | None = None
    email: str | None = None
    address: str | None = None
    gst_number: str | None = None
    emergency_contact: str | None = None
    products_supplied: str | None = None
    machines_supported: str | None = None
    warranty_notes: str | None = None
    purchase_notes: str | None = None


class VendorCreate(VendorBase):
    pass


class VendorUpdate(BaseModel):
    name: str | None = None
    phone: str | None = None
    email: str | None = None
    address: str | None = None
    gst_number: str | None = None
    emergency_contact: str | None = None
    products_supplied: str | None = None
    machines_supported: str | None = None
    warranty_notes: str | None = None
    purchase_notes: str | None = None


class VendorRead(VendorBase):
    id: str
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True


class VendorListResponse(BaseModel):
    vendors: list[VendorRead]
    total: int
