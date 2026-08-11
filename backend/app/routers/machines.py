"""REST API endpoints for machine CRUD operations."""

import uuid as _uuid

from fastapi import APIRouter, Depends, HTTPException, UploadFile, status
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.document import DocumentListResponse, DocumentRead
from app.schemas.machine import (
    MachineCreate,
    MachineListResponse,
    MachineRead,
    MachineUpdate,
)
from app.services.machine_service import MachineService

router = APIRouter(prefix="/machines", tags=["Machines"])


def _service(db: AsyncSession = Depends(get_db)) -> MachineService:
    return MachineService(db)


# ── List ──────────────────────────────────────────────────────────────────────


@router.get("", response_model=MachineListResponse)
async def list_machines(
    machine_type: str | None = None,
    current_status: str | None = None,
    plant: str | None = None,
    search: str | None = None,
    svc: MachineService = Depends(_service),
) -> MachineListResponse:
    """Return all machines with optional query filters."""
    machines = await svc.get_all(
        machine_type=machine_type,
        current_status=current_status,
        plant=plant,
        search=search,
    )
    return MachineListResponse(
        count=len(machines),
        machines=machines,
    )


# ── Get by ID ─────────────────────────────────────────────────────────────────


@router.get("/{machine_uuid}", response_model=MachineRead)
async def get_machine(
    machine_uuid: str,
    svc: MachineService = Depends(_service),
) -> MachineRead:
    """Return a single machine by its UUID or Machine ID."""
    machine = await svc.get_by_id(machine_uuid)
    if machine is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Machine {machine_uuid} not found.",
        )
    return machine


# ── Get Linked Documents ──────────────────────────────────────────────────────


@router.get("/{machine_uuid}/documents", response_model=DocumentListResponse)
async def get_machine_documents(
    machine_uuid: str,
    svc: MachineService = Depends(_service),
) -> DocumentListResponse:
    """Return all technical manuals, SOPs, and reports linked to this machine."""
    docs = await svc.get_linked_documents(machine_uuid)
    return DocumentListResponse(
        count=len(docs),
        documents=[DocumentRead.model_validate(d) for d in docs],
    )


@router.get("/{machine_uuid}/timeline")
async def get_machine_timeline(
    machine_uuid: str,
    svc: MachineService = Depends(_service),
) -> list[dict]:
    """Return chronological event timeline for this machine."""
    return await svc.get_machine_timeline(machine_uuid)


# ── Create ────────────────────────────────────────────────────────────────────


@router.post("", response_model=MachineRead, status_code=status.HTTP_201_CREATED)
async def create_machine(
    data: MachineCreate,
    svc: MachineService = Depends(_service),
) -> MachineRead:
    """Create a new machine record."""
    return await svc.create(data)


# ── Update ────────────────────────────────────────────────────────────────────


@router.put("/{machine_uuid}", response_model=MachineRead)
async def update_machine(
    machine_uuid: str,
    data: MachineUpdate,
    svc: MachineService = Depends(_service),
) -> MachineRead:
    """Update an existing machine (partial update)."""
    machine = await svc.update(machine_uuid, data)
    if machine is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Machine {machine_uuid} not found.",
        )
    return machine


# ── Delete ────────────────────────────────────────────────────────────────────


@router.delete("/{machine_uuid}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_machine(
    machine_uuid: str,
    svc: MachineService = Depends(_service),
) -> None:
    """Delete a machine by its UUID."""
    deleted = await svc.delete(machine_uuid)
    if not deleted:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Machine {machine_uuid} not found.",
        )


# ── Image Upload ─────────────────────────────────────────────────────────────


@router.post("/upload-image", status_code=status.HTTP_200_OK)
async def upload_image(file: UploadFile) -> dict[str, str]:
    """Accept an image file and return a URL."""
    if file.content_type not in ("image/jpeg", "image/png", "image/webp"):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Only JPEG, PNG, and WebP images are accepted.",
        )

    fake_key = _uuid.uuid4().hex[:12]
    mocked_url = (
        f"https://castcare-assets.s3.amazonaws.com/machines/{fake_key}_{file.filename}"
    )
    return {"url": mocked_url, "filename": file.filename or "unknown"}
