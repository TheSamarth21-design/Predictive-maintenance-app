"""Business-logic service for Vendor management."""

import logging
from sqlalchemy import select, func as sa_func, or_
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.vendor import Vendor
from app.schemas.vendor import VendorCreate, VendorUpdate

logger = logging.getLogger(__name__)


class VendorService:
    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    async def get_all(self, search: str | None = None, limit: int = 50, offset: int = 0) -> tuple[list[Vendor], int]:
        stmt = select(Vendor)
        count_stmt = select(sa_func.count()).select_from(Vendor)

        if search:
            q = f"%{search}%"
            filter_clause = or_(
                Vendor.name.ilike(q),
                Vendor.products_supplied.ilike(q),
                Vendor.machines_supported.ilike(q),
                Vendor.address.ilike(q),
            )
            stmt = stmt.where(filter_clause)
            count_stmt = count_stmt.where(filter_clause)

        stmt = stmt.order_by(Vendor.name).offset(offset).limit(limit)

        total_res = await self.db.execute(count_stmt)
        total = total_res.scalar_one()

        res = await self.db.execute(stmt)
        vendors = list(res.scalars().all())

        return vendors, total

    async def get_by_id(self, vendor_id: str) -> Vendor | None:
        stmt = select(Vendor).where(Vendor.id == vendor_id)
        res = await self.db.execute(stmt)
        return res.scalar_one_or_none()

    async def create(self, data: VendorCreate) -> Vendor:
        vendor = Vendor(**data.model_dump())
        self.db.add(vendor)
        await self.db.flush()
        await self.db.refresh(vendor)
        return vendor

    async def update(self, vendor_id: str, data: VendorUpdate) -> Vendor | None:
        vendor = await self.get_by_id(vendor_id)
        if not vendor:
            return None
        for key, value in data.model_dump(exclude_unset=True).items():
            setattr(vendor, key, value)
        await self.db.flush()
        await self.db.refresh(vendor)
        return vendor

    async def delete(self, vendor_id: str) -> bool:
        vendor = await self.get_by_id(vendor_id)
        if not vendor:
            return False
        await self.db.delete(vendor)
        await self.db.flush()
        return True
