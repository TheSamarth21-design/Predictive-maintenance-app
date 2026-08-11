"""REST API endpoints for Spare Parts inventory management."""

from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.spare_part import (
    SparePartCreate,
    SparePartListResponse,
    SparePartRead,
    SparePartUpdate,
)
from app.services.spare_part_service import SparePartService

router = APIRouter(prefix="/spare-parts", tags=["Spare Parts"])


def _service(db: AsyncSession = Depends(get_db)) -> SparePartService:
    return SparePartService(db)


def _to_read(part) -> SparePartRead:
    res = SparePartRead.model_validate(part)
    res.is_low_stock = part.quantity_in_stock <= part.min_stock_level
    return res


# ── List Spare Parts ─────────────────────────────────────────────────────────


@router.get("", response_model=SparePartListResponse)
async def list_spare_parts(
    category: str | None = None,
    low_stock_only: bool = False,
    machine_id: str | None = None,
    search: str | None = None,
    svc: SparePartService = Depends(_service),
) -> SparePartListResponse:
    """Return all spare parts in inventory with optional filters."""
    parts, low_stock_count = await svc.get_all(
        category=category,
        low_stock_only=low_stock_only,
        machine_id=machine_id,
        search=search,
    )
    return SparePartListResponse(
        count=len(parts),
        low_stock_count=low_stock_count,
        spare_parts=[_to_read(p) for p in parts],
    )


# ── Get Single Spare Part ────────────────────────────────────────────────────


@router.get("/{part_id}", response_model=SparePartRead)
async def get_spare_part(
    part_id: str,
    svc: SparePartService = Depends(_service),
) -> SparePartRead:
    """Return a single spare part by UUID."""
    part = await svc.get_by_id(part_id)
    if part is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Spare part {part_id} not found.",
        )
    return _to_read(part)


# ── Add New Spare Part ───────────────────────────────────────────────────────


@router.post("", response_model=SparePartRead, status_code=status.HTTP_201_CREATED)
async def create_spare_part(
    data: SparePartCreate,
    svc: SparePartService = Depends(_service),
) -> SparePartRead:
    """Add a new spare part to factory store inventory."""
    part = await svc.create(data)
    return _to_read(part)


# ── Update Spare Part ────────────────────────────────────────────────────────


@router.put("/{part_id}", response_model=SparePartRead)
async def update_spare_part(
    part_id: str,
    data: SparePartUpdate,
    svc: SparePartService = Depends(_service),
) -> SparePartRead:
    """Update spare part quantity, location, or details."""
    part = await svc.update(part_id, data)
    if part is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Spare part {part_id} not found.",
        )
    return _to_read(part)


# ── Delete Spare Part ────────────────────────────────────────────────────────


@router.delete("/{part_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_spare_part(
    part_id: str,
    svc: SparePartService = Depends(_service),
) -> None:
    """Delete a spare part record from inventory."""
    deleted = await svc.delete(part_id)
    if not deleted:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Spare part {part_id} not found.",
        )
