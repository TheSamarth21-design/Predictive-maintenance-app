"""REST API endpoints for Maintenance Record CRUD operations."""

from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.maintenance import (
    MaintenanceRecordCreate,
    MaintenanceRecordListResponse,
    MaintenanceRecordRead,
    MaintenanceRecordUpdate,
)
from app.services.maintenance_service import MaintenanceService

router = APIRouter(prefix="/maintenance", tags=["Maintenance"])


def _service(db: AsyncSession = Depends(get_db)) -> MaintenanceService:
    return MaintenanceService(db)


# ── List Records ─────────────────────────────────────────────────────────────


@router.get("", response_model=MaintenanceRecordListResponse)
async def list_maintenance_records(
    machine_id: str | None = None,
    maintenance_type: str | None = None,
    status_filter: str | None = None,
    search: str | None = None,
    svc: MaintenanceService = Depends(_service),
) -> MaintenanceRecordListResponse:
    """Return maintenance records with optional query filters."""
    records = await svc.get_all(
        machine_id=machine_id,
        maintenance_type=maintenance_type,
        status_filter=status_filter,
        search=search,
    )
    return MaintenanceRecordListResponse(
        count=len(records),
        records=[MaintenanceRecordRead.model_validate(r) for r in records],
    )


# ── Get Maintenance Stats ────────────────────────────────────────────────────


@router.get("/stats", status_code=status.HTTP_200_OK)
async def get_maintenance_stats(
    svc: MaintenanceService = Depends(_service),
) -> dict:
    """Return overall maintenance metrics (total count, breakdown count, downtime, costs)."""
    return await svc.get_stats()


# ── Get Single Record ─────────────────────────────────────────────────────────


@router.get("/{record_id}", response_model=MaintenanceRecordRead)
async def get_maintenance_record(
    record_id: str,
    svc: MaintenanceService = Depends(_service),
) -> MaintenanceRecordRead:
    """Return a single maintenance record by UUID."""
    record = await svc.get_by_id(record_id)
    if record is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Maintenance record {record_id} not found.",
        )
    return MaintenanceRecordRead.model_validate(record)


# ── Log / Create Maintenance Record ──────────────────────────────────────────


@router.post("", response_model=MaintenanceRecordRead, status_code=status.HTTP_201_CREATED)
async def create_maintenance_record(
    data: MaintenanceRecordCreate,
    svc: MaintenanceService = Depends(_service),
) -> MaintenanceRecordRead:
    """Log a new maintenance activity for a machine."""
    record = await svc.create(data)
    return MaintenanceRecordRead.model_validate(record)


# ── Update Maintenance Record ────────────────────────────────────────────────


@router.put("/{record_id}", response_model=MaintenanceRecordRead)
async def update_maintenance_record(
    record_id: str,
    data: MaintenanceRecordUpdate,
    svc: MaintenanceService = Depends(_service),
) -> MaintenanceRecordRead:
    """Update an existing maintenance record."""
    record = await svc.update(record_id, data)
    if record is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Maintenance record {record_id} not found.",
        )
    return MaintenanceRecordRead.model_validate(record)


# ── Delete Maintenance Record ────────────────────────────────────────────────


@router.delete("/{record_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_maintenance_record(
    record_id: str,
    svc: MaintenanceService = Depends(_service),
) -> None:
    """Delete a maintenance record by UUID."""
    deleted = await svc.delete(record_id)
    if not deleted:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Maintenance record {record_id} not found.",
        )
