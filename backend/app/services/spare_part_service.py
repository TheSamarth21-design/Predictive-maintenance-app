"""Business-logic layer for Spare Parts inventory operations."""

from fastapi import HTTPException, status
from sqlalchemy import select, func as sa_func
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.spare_part import SparePart
from app.schemas.spare_part import SparePartCreate, SparePartUpdate


class SparePartService:
    """Encapsulates all database operations for factory spare parts."""

    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    # ── List ──────────────────────────────────────────────────────────

    async def get_all(
        self,
        *,
        category: str | None = None,
        low_stock_only: bool = False,
        machine_id: str | None = None,
        search: str | None = None,
    ) -> tuple[list[SparePart], int]:
        """Return spare parts with optional filters and low-stock count."""
        stmt = select(SparePart).order_by(SparePart.name)

        if category:
            stmt = stmt.where(SparePart.category == category)
        if low_stock_only:
            stmt = stmt.where(SparePart.quantity_in_stock <= SparePart.min_stock_level)
        if search:
            pattern = f"%{search}%"
            stmt = stmt.where(
                SparePart.name.ilike(pattern)
                | SparePart.part_number.ilike(pattern)
                | SparePart.category.ilike(pattern)
                | SparePart.supplier_name.ilike(pattern)
            )

        result = await self.db.execute(stmt)
        parts = list(result.scalars().all())

        # Filter in Python for machine compatibility if machine_id provided
        if machine_id:
            parts = [
                p for p in parts
                if p.compatible_machine_ids and machine_id in p.compatible_machine_ids
            ]

        low_stock_count = sum(1 for p in parts if p.quantity_in_stock <= p.min_stock_level)

        return parts, low_stock_count

    # ── Get by ID ─────────────────────────────────────────────────────

    async def get_by_id(self, part_id: str) -> SparePart | None:
        """Return a single spare part or None."""
        stmt = select(SparePart).where(SparePart.id == part_id)
        result = await self.db.execute(stmt)
        return result.scalar_one_or_none()

    # ── Create ────────────────────────────────────────────────────────

    async def create(self, data: SparePartCreate) -> SparePart:
        """Insert a new spare part record."""
        part = SparePart(**data.model_dump())
        self.db.add(part)
        try:
            await self.db.flush()
            await self.db.refresh(part)
            return part
        except IntegrityError:
            await self.db.rollback()
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail=f"Part number '{data.part_number}' already exists.",
            )

    # ── Update ────────────────────────────────────────────────────────

    async def update(self, part_id: str, data: SparePartUpdate) -> SparePart | None:
        """Partially update an existing spare part."""
        part = await self.get_by_id(part_id)
        if part is None:
            return None

        update_data = data.model_dump(exclude_unset=True)
        for field, value in update_data.items():
            setattr(part, field, value)

        try:
            await self.db.flush()
            await self.db.refresh(part)
            return part
        except IntegrityError:
            await self.db.rollback()
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail=f"Part number '{data.part_number}' is already in use.",
            )

    # ── Delete ────────────────────────────────────────────────────────

    async def delete(self, part_id: str) -> bool:
        """Delete a spare part record."""
        part = await self.get_by_id(part_id)
        if part is None:
            return False

        await self.db.delete(part)
        await self.db.flush()
        return True
