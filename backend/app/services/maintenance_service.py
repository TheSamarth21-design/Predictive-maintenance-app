"""Business-logic layer for Maintenance Record CRUD operations."""

from datetime import datetime
from fastapi import HTTPException, status
from sqlalchemy import select, func as sa_func
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.maintenance import MaintenanceRecord
from app.schemas.maintenance import MaintenanceRecordCreate, MaintenanceRecordUpdate


class MaintenanceService:
    """Encapsulates all database operations for maintenance activities."""

    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    # ── List ──────────────────────────────────────────────────────────

    async def get_all(
        self,
        *,
        machine_id: str | None = None,
        maintenance_type: str | None = None,
        status_filter: str | None = None,
        search: str | None = None,
    ) -> list[MaintenanceRecord]:
        """Return maintenance records with optional filters."""
        stmt = select(MaintenanceRecord).order_by(MaintenanceRecord.performed_at.desc())

        if machine_id:
            stmt = stmt.where(MaintenanceRecord.machine_id == machine_id)
        if maintenance_type:
            stmt = stmt.where(MaintenanceRecord.maintenance_type == maintenance_type)
        if status_filter:
            stmt = stmt.where(MaintenanceRecord.status == status_filter)
        if search:
            pattern = f"%{search}%"
            stmt = stmt.where(
                MaintenanceRecord.title.ilike(pattern)
                | MaintenanceRecord.description.ilike(pattern)
                | MaintenanceRecord.root_cause.ilike(pattern)
                | MaintenanceRecord.technician_name.ilike(pattern)
            )

        result = await self.db.execute(stmt)
        return list(result.scalars().all())

    # ── Get by ID ─────────────────────────────────────────────────────

    async def get_by_id(self, record_id: str) -> MaintenanceRecord | None:
        """Return a single maintenance record or None."""
        stmt = select(MaintenanceRecord).where(MaintenanceRecord.id == record_id)
        result = await self.db.execute(stmt)
        return result.scalar_one_or_none()

    # ── Create ────────────────────────────────────────────────────────

    async def create(self, data: MaintenanceRecordCreate) -> MaintenanceRecord:
        """Insert a new maintenance record."""
        payload = data.model_dump()
        if not payload.get("performed_at"):
            payload["performed_at"] = datetime.now()

        record = MaintenanceRecord(**payload)
        self.db.add(record)
        await self.db.flush()
        await self.db.refresh(record)
        return record

    # ── Update ────────────────────────────────────────────────────────

    async def update(self, record_id: str, data: MaintenanceRecordUpdate) -> MaintenanceRecord | None:
        """Partially update an existing maintenance record."""
        record = await self.get_by_id(record_id)
        if record is None:
            return None

        update_data = data.model_dump(exclude_unset=True)
        for field, value in update_data.items():
            setattr(record, field, value)

        await self.db.flush()
        await self.db.refresh(record)
        return record

    # ── Delete ────────────────────────────────────────────────────────

    async def delete(self, record_id: str) -> bool:
        """Delete a maintenance record."""
        record = await self.get_by_id(record_id)
        if record is None:
            return False

        await self.db.delete(record)
        await self.db.flush()
        return True

    # ── Aggregates ───────────────────────────────────────────────────

    async def get_stats(self) -> dict:
        """Return summary stats of maintenance activities."""
        total_stmt = select(sa_func.count(MaintenanceRecord.id))
        total = (await self.db.execute(total_stmt)).scalar() or 0

        breakdown_stmt = select(sa_func.count(MaintenanceRecord.id)).where(
            MaintenanceRecord.maintenance_type == "Breakdown"
        )
        breakdowns = (await self.db.execute(breakdown_stmt)).scalar() or 0

        total_downtime_stmt = select(sa_func.sum(MaintenanceRecord.downtime_hours))
        downtime = (await self.db.execute(total_downtime_stmt)).scalar() or 0.0

        total_cost_stmt = select(sa_func.sum(MaintenanceRecord.cost))
        total_cost = (await self.db.execute(total_cost_stmt)).scalar() or 0.0

        return {
            "total_records": total,
            "breakdowns": breakdowns,
            "total_downtime_hours": round(float(downtime), 2),
            "total_maintenance_cost": round(float(total_cost), 2),
        }
