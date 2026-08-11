"""Business-logic layer for Machine CRUD operations."""

import json
from fastapi import HTTPException, status
from sqlalchemy import select, func as sa_func
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.machine import Machine
from app.models.document import Document
from app.models.maintenance import MaintenanceRecord
from app.schemas.machine import MachineCreate, MachineUpdate, MachineRead


class MachineService:
    """Encapsulates all database operations for machines."""

    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    def _enrich_machine(self, machine: Machine, doc_count: int = 0, maint_count: int = 0) -> MachineRead:
        """Convert ORM Machine to MachineRead schema with extra V2 metadata."""
        read_obj = MachineRead.model_validate(machine)
        read_obj.linked_documents_count = doc_count
        read_obj.maintenance_count = maint_count
        read_obj.qr_payload = json.dumps({
            "type": "castcare_machine",
            "id": machine.id,
            "machine_id": machine.machine_id,
            "name": machine.name,
        })
        return read_obj

    # ── List ──────────────────────────────────────────────────────────

    async def get_all(
        self,
        *,
        machine_type: str | None = None,
        current_status: str | None = None,
        plant: str | None = None,
        search: str | None = None,
    ) -> list[MachineRead]:
        """Return machines with optional filters and enriched counts."""
        stmt = select(Machine).order_by(Machine.name)

        if machine_type:
            stmt = stmt.where(Machine.machine_type == machine_type)
        if current_status:
            stmt = stmt.where(Machine.current_status == current_status)
        if plant:
            stmt = stmt.where(Machine.plant == plant)
        if search:
            pattern = f"%{search}%"
            stmt = stmt.where(
                Machine.name.ilike(pattern)
                | Machine.machine_id.ilike(pattern)
                | Machine.manufacturer.ilike(pattern)
            )

        result = await self.db.execute(stmt)
        machines = list(result.scalars().all())

        enriched = []
        for m in machines:
            # Query counts
            doc_stmt = select(sa_func.count(Document.id)).where(Document.machine_id == m.id)
            doc_count = (await self.db.execute(doc_stmt)).scalar() or 0

            maint_stmt = select(sa_func.count(MaintenanceRecord.id)).where(MaintenanceRecord.machine_id == m.id)
            maint_count = (await self.db.execute(maint_stmt)).scalar() or 0

            enriched.append(self._enrich_machine(m, doc_count, maint_count))

        return enriched

    # ── Get by ID ─────────────────────────────────────────────────────

    async def get_by_id(self, machine_uuid: str) -> MachineRead | None:
        """Return a single machine enriched or None."""
        stmt = select(Machine).where(
            (Machine.id == machine_uuid) | (Machine.machine_id == machine_uuid)
        )
        result = await self.db.execute(stmt)
        machine = result.scalar_one_or_none()
        if machine is None:
            return None

        doc_stmt = select(sa_func.count(Document.id)).where(Document.machine_id == machine.id)
        doc_count = (await self.db.execute(doc_stmt)).scalar() or 0

        maint_stmt = select(sa_func.count(MaintenanceRecord.id)).where(MaintenanceRecord.machine_id == machine.id)
        maint_count = (await self.db.execute(maint_stmt)).scalar() or 0

        return self._enrich_machine(machine, doc_count, maint_count)

    # ── Get Raw ORM Machine ──────────────────────────────────────────

    async def get_orm_by_id(self, machine_uuid: str) -> Machine | None:
        stmt = select(Machine).where(
            (Machine.id == machine_uuid) | (Machine.machine_id == machine_uuid)
        )
        result = await self.db.execute(stmt)
        return result.scalar_one_or_none()

    # ── Create ────────────────────────────────────────────────────────

    async def create(self, data: MachineCreate) -> MachineRead:
        """Insert a new machine record."""
        machine = Machine(**data.model_dump())
        self.db.add(machine)
        try:
            await self.db.flush()
            await self.db.refresh(machine)
            return self._enrich_machine(machine, 0, 0)
        except IntegrityError:
            await self.db.rollback()
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail=f"Machine ID '{data.machine_id}' already exists in inventory.",
            )

    # ── Update ────────────────────────────────────────────────────────

    async def update(self, machine_uuid: str, data: MachineUpdate) -> MachineRead | None:
        """Partially update an existing machine."""
        machine = await self.get_orm_by_id(machine_uuid)
        if machine is None:
            return None

        update_data = data.model_dump(exclude_unset=True)
        for field, value in update_data.items():
            setattr(machine, field, value)

        try:
            await self.db.flush()
            await self.db.refresh(machine)
            doc_stmt = select(sa_func.count(Document.id)).where(Document.machine_id == machine.id)
            doc_count = (await self.db.execute(doc_stmt)).scalar() or 0

            maint_stmt = select(sa_func.count(MaintenanceRecord.id)).where(MaintenanceRecord.machine_id == machine.id)
            maint_count = (await self.db.execute(maint_stmt)).scalar() or 0
            return self._enrich_machine(machine, doc_count, maint_count)
        except IntegrityError:
            await self.db.rollback()
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail=f"Machine ID '{data.machine_id}' is already in use by another machine.",
            )

    # ── Delete ────────────────────────────────────────────────────────

    async def delete(self, machine_uuid: str) -> bool:
        """Delete a machine. Returns True if found and deleted."""
        machine = await self.get_orm_by_id(machine_uuid)
        if machine is None:
            return False

        await self.db.delete(machine)
        await self.db.flush()
        return True

    # ── Linked Documents ──────────────────────────────────────────────

    async def get_linked_documents(self, machine_uuid: str) -> list[Document]:
        """Get documents linked to this machine."""
        machine = await self.get_orm_by_id(machine_uuid)
        if machine is None:
            return []

        stmt = select(Document).where(Document.machine_id == machine.id).order_by(Document.created_at.desc())
        result = await self.db.execute(stmt)
        return list(result.scalars().all())

    # ── Machine Event Timeline ────────────────────────────────────────

    async def get_machine_timeline(self, machine_uuid: str) -> list[dict]:
        """Return chronological timeline events for a machine."""
        machine = await self.get_orm_by_id(machine_uuid)
        if machine is None:
            return []

        events = []

        # 1. Maintenance Events
        m_stmt = select(MaintenanceRecord).where(MaintenanceRecord.machine_id == machine.id).order_by(MaintenanceRecord.performed_at.desc())
        maint_recs = (await self.db.execute(m_stmt)).scalars().all()
        for rec in maint_recs:
            events.append({
                "type": "maintenance",
                "title": f"{rec.title} ({rec.maintenance_type})",
                "subtitle": f"Tech: {rec.technician_name or 'N/A'} | Cost: ${rec.cost} | Downtime: {rec.downtime_hours}h",
                "date": rec.performed_at.isoformat() if rec.performed_at else "",
                "status": rec.status,
                "lubrication_type": rec.lubrication_type,
            })

        # 2. Document Upload Events
        d_stmt = select(Document).where(Document.machine_id == machine.id).order_by(Document.created_at.desc())
        docs = (await self.db.execute(d_stmt)).scalars().all()
        for d in docs:
            events.append({
                "type": "document",
                "title": f"Uploaded: {d.filename}",
                "subtitle": f"Category: {d.document_category} | Version: {d.version or '1.0'}",
                "date": d.created_at.isoformat() if d.created_at else "",
                "status": d.status or "Active",
            })

        # 3. Installation Event
        if machine.created_at:
            events.append({
                "type": "installation",
                "title": f"Machine Installed: {machine.name}",
                "subtitle": f"Location: {machine.location or machine.plant or 'Main Plant'}",
                "date": machine.created_at.isoformat(),
                "status": "Operational",
            })

        events.sort(key=lambda x: x["date"], reverse=True)
        return events
