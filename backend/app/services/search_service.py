"""Factory Assistant Search Engine service.

Searches Machines, Documents, Maintenance Logs, Spare Parts, Vendors, and Vector Embeddings
in a single unified pass with relevance ranking, transparent source attribution, and actionable shortcuts.
"""

import logging
from sqlalchemy import select, or_
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.security import sanitize_prompt_input
from app.models.machine import Machine
from app.models.document import Document
from app.models.maintenance import MaintenanceRecord
from app.models.spare_part import SparePart
from app.models.vendor import Vendor
from app.schemas.search import QuickAction, SearchResultItem, UniversalSearchResponse
from app.services import ai_service, vector_store

logger = logging.getLogger(__name__)


class SearchService:
    """Unified multi-domain industrial search engine & Factory Assistant."""

    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    async def universal_search(self, query: str, machine_id: str | None = None, top_k: int = 10) -> UniversalSearchResponse:
        """Perform unified search across all factory datasets with optional Machine context binding."""
        sanitized_q = sanitize_prompt_input(query)
        q_clean = sanitized_q.strip()
        pattern = f"%{q_clean}%"

        # If context machine_id is provided, fetch active machine first
        context_machine = None
        if machine_id:
            m_res = await self.db.execute(select(Machine).where((Machine.id == machine_id) | (Machine.machine_id == machine_id)))
            context_machine = m_res.scalar_one_or_none()
            if context_machine:
                q_clean = f"{context_machine.name} {context_machine.machine_id} {q_clean}"
                pattern = f"%{query.strip()}%"

        # ── 1. Machines Search ──────────────────────────────────────────
        m_stmt = select(Machine).where(
            or_(
                Machine.name.ilike(pattern),
                Machine.machine_id.ilike(pattern),
                Machine.machine_type.ilike(pattern),
                Machine.manufacturer.ilike(pattern),
                Machine.location.ilike(pattern),
                Machine.plant.ilike(pattern),
                Machine.required_oil.ilike(pattern),
                Machine.description.ilike(pattern),
            )
        ).limit(top_k)
        m_results = (await self.db.execute(m_stmt)).scalars().all()

        machine_items = [
            SearchResultItem(
                entity_type="machine",
                id=m.id,
                title=f"{m.name} ({m.machine_id})",
                subtitle=f"Type: {m.machine_type} | Location: {m.location or m.plant or 'Factory'}",
                description=m.description or f"Manufacturer: {m.manufacturer or 'N/A'}, Required Oil: {m.required_oil or 'N/A'}",
                relevance_score=1.0,
                metadata={
                    "machine_id": m.machine_id,
                    "status": m.current_status,
                    "type": m.machine_type,
                    "required_oil": m.required_oil,
                },
            )
            for m in m_results
        ]

        # ── 2. Maintenance Records Search ──────────────────────────────
        maint_stmt = select(MaintenanceRecord, Machine).join(
            Machine, MaintenanceRecord.machine_id == Machine.id, isouter=True
        ).where(
            or_(
                MaintenanceRecord.title.ilike(pattern),
                MaintenanceRecord.description.ilike(pattern),
                MaintenanceRecord.root_cause.ilike(pattern),
                MaintenanceRecord.technician_name.ilike(pattern),
            )
        ).order_by(MaintenanceRecord.performed_at.desc()).limit(top_k)
        maint_results = (await self.db.execute(maint_stmt)).all()

        maint_items = [
            SearchResultItem(
                entity_type="maintenance",
                id=rec.id,
                title=f"{rec.title} - [{rec.maintenance_type}]",
                subtitle=f"Machine: {mach.name if mach else rec.machine_id} | Tech: {rec.technician_name or 'N/A'}",
                description=rec.description or rec.root_cause or f"Downtime: {rec.downtime_hours} hrs, Cost: ${rec.cost}",
                relevance_score=0.9,
                metadata={
                    "machine_id": rec.machine_id,
                    "type": rec.maintenance_type,
                    "cost": rec.cost,
                },
            )
            for rec, mach in maint_results
        ]

        # ── 3. Spare Parts Search ───────────────────────────────────────
        sp_stmt = select(SparePart).where(
            or_(
                SparePart.name.ilike(pattern),
                SparePart.part_number.ilike(pattern),
                SparePart.category.ilike(pattern),
                SparePart.supplier_name.ilike(pattern),
                SparePart.specification.ilike(pattern),
            )
        ).limit(top_k)
        sp_results = (await self.db.execute(sp_stmt)).scalars().all()

        spare_items = [
            SearchResultItem(
                entity_type="spare_part",
                id=sp.id,
                title=f"{sp.name} (PN: {sp.part_number})",
                subtitle=f"Stock: {sp.quantity_in_stock} {sp.unit_of_measure} | Location: {sp.storage_location or 'Store'}",
                description=f"Category: {sp.category or 'General'} | Supplier: {sp.supplier_name or 'N/A'} | Unit Cost: ${sp.unit_cost}",
                relevance_score=0.85,
                metadata={
                    "part_number": sp.part_number,
                    "stock": sp.quantity_in_stock,
                    "supplier": sp.supplier_name,
                },
            )
            for sp in sp_results
        ]

        # ── 4. Vendors Search ───────────────────────────────────────────
        v_stmt = select(Vendor).where(
            or_(
                Vendor.name.ilike(pattern),
                Vendor.products_supplied.ilike(pattern),
                Vendor.machines_supported.ilike(pattern),
            )
        ).limit(top_k)
        v_results = (await self.db.execute(v_stmt)).scalars().all()

        vendor_items = [
            SearchResultItem(
                entity_type="vendor",
                id=v.id,
                title=v.name,
                subtitle=f"Phone: {v.phone or 'N/A'} | Email: {v.email or 'N/A'}",
                description=v.products_supplied or v.machines_supported or "Equipment Supplier",
                relevance_score=0.8,
                metadata={"phone": v.phone, "email": v.email},
            )
            for v in v_results
        ]

        # ── 5. Knowledge Documents Search (DB + Vector Search) ─────────
        doc_stmt = select(Document).where(
            or_(
                Document.filename.ilike(pattern),
                Document.ai_summary.ilike(pattern),
                Document.document_category.ilike(pattern),
                Document.extracted_text.ilike(pattern),
            )
        ).limit(top_k)
        doc_db_results = (await self.db.execute(doc_stmt)).scalars().all()

        doc_items_map = {}
        for d in doc_db_results:
            doc_items_map[d.id] = SearchResultItem(
                entity_type="document",
                id=d.id,
                title=d.filename,
                subtitle=f"Category: {d.document_category} | Format: {d.file_type.upper()}",
                description=d.ai_summary or (d.extracted_text[:250] if d.extracted_text else ""),
                relevance_score=0.8,
                metadata={
                    "category": d.document_category,
                    "file_type": d.file_type,
                },
            )

        # Semantic Vector Search Enrich
        embeddings = await ai_service.generate_embeddings([q_clean])
        if embeddings:
            vector_hits = vector_store.search_similar(embeddings[0], top_k=top_k)
            for hit in vector_hits:
                doc_id = hit["document_id"]
                if doc_id not in doc_items_map:
                    doc = await self.db.get(Document, doc_id)
                    if doc:
                        doc_items_map[doc_id] = SearchResultItem(
                            entity_type="document",
                            id=doc.id,
                            title=doc.filename,
                            subtitle=f"Category: {doc.document_category} | Source Match",
                            description=hit["text"][:300],
                            relevance_score=float(hit["relevance_score"]),
                            metadata={
                                "category": doc.document_category,
                                "matched_snippet": hit["text"][:200],
                            },
                        )

        doc_items = list(doc_items_map.values())
        total_matches = len(machine_items) + len(maint_items) + len(spare_items) + len(vendor_items) + len(doc_items)

        # Build context snippets for Factory Assistant
        context_snippets = []
        for item in machine_items[:2] + maint_items[:2] + spare_items[:2] + vendor_items[:2] + doc_items[:3]:
            context_snippets.append({"filename": item.title, "text": f"{item.subtitle} - {item.description}"})

        ai_answer = await ai_service.generate_search_answer(q_clean, context_snippets)

        # Build Quick Actions & Sources
        source_references = [item.title for item in (machine_items[:2] + doc_items[:2] + maint_items[:2] + spare_items[:1])]
        quick_actions: list[QuickAction] = []

        if machine_items:
            quick_actions.append(QuickAction(label="View Machine", action_type="navigate_machine", target_id=machine_items[0].id))
        if doc_items:
            quick_actions.append(QuickAction(label="Open Manual / SOP", action_type="navigate_doc", target_id=doc_items[0].id))
        if maint_items:
            quick_actions.append(QuickAction(label="View Maintenance History", action_type="navigate_maint", target_id=maint_items[0].id))
        if spare_items:
            quick_actions.append(QuickAction(label="View Spare Parts", action_type="navigate_part", target_id=spare_items[0].id))
        if vendor_items:
            quick_actions.append(QuickAction(label="Contact Vendor", action_type="navigate_vendor", target_id=vendor_items[0].id))

        confidence_level = "High" if total_matches >= 3 else ("Medium" if total_matches > 0 else "Low")

        return UniversalSearchResponse(
            query=q_clean,
            total_matches=total_matches,
            machines=machine_items,
            documents=doc_items,
            maintenance=maint_items,
            spare_parts=spare_items,
            vendors=vendor_items,
            ai_answer=ai_answer,
            confidence_level=confidence_level,
            source_references=source_references,
            quick_actions=quick_actions,
        )
