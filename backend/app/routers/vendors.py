"""FastAPI REST API router for Vendor Management."""

import logging
from typing import Annotated

from fastapi import APIRouter, Depends, HTTPException, Query, status
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.vendor import VendorCreate, VendorListResponse, VendorRead, VendorUpdate
from app.services.vendor_service import VendorService

logger = logging.getLogger(__name__)

router = APIRouter(prefix="/api/v1/vendors", tags=["Vendors"])


@router.get("", response_model=VendorListResponse)
async def list_vendors(
    db: Annotated[AsyncSession, Depends(get_db)],
    search: str | None = Query(None, description="Search vendors by name, products, address"),
    limit: int = Query(50, ge=1, le=100),
    offset: int = Query(0, ge=0),
):
    """Retrieve paginated list of equipment and spare parts vendors."""
    service = VendorService(db)
    vendors, total = await service.get_all(search=search, limit=limit, offset=offset)
    return VendorListResponse(
        vendors=[VendorRead.model_validate(v) for v in vendors],
        total=total,
    )


@router.post("", response_model=VendorRead, status_code=status.HTTP_210_CREATED if hasattr(status, "HTTP_210_CREATED") else status.HTTP_201_CREATED)
async def create_vendor(
    data: VendorCreate,
    db: Annotated[AsyncSession, Depends(get_db)],
):
    """Register a new vendor/supplier."""
    service = VendorService(db)
    vendor = await service.create(data)
    await db.commit()
    return VendorRead.model_validate(vendor)


@router.get("/{vendor_id}", response_model=VendorRead)
async def get_vendor(
    vendor_id: str,
    db: Annotated[AsyncSession, Depends(get_db)],
):
    """Get detailed vendor profile by ID."""
    service = VendorService(db)
    vendor = await service.get_by_id(vendor_id)
    if not vendor:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Vendor not found")
    return VendorRead.model_validate(vendor)


@router.put("/{vendor_id}", response_model=VendorRead)
async def update_vendor(
    vendor_id: str,
    data: VendorUpdate,
    db: Annotated[AsyncSession, Depends(get_db)],
):
    """Update vendor contact or supply details."""
    service = VendorService(db)
    vendor = await service.update(vendor_id, data)
    if not vendor:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Vendor not found")
    await db.commit()
    return VendorRead.model_validate(vendor)


@router.delete("/{vendor_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_vendor(
    vendor_id: str,
    db: Annotated[AsyncSession, Depends(get_db)],
):
    """Delete vendor record."""
    service = VendorService(db)
    success = await service.delete(vendor_id)
    if not success:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Vendor not found")
    await db.commit()
