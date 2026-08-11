"""Business-logic layer for Knowledge Base document operations."""

import os
import uuid
import logging
from pathlib import Path

from fastapi import UploadFile
from sqlalchemy import select, func as sa_func
from sqlalchemy.ext.asyncio import AsyncSession

from app.config import settings
from app.models.document import Document, ProcessingStatus
from app.core.security import validate_uploaded_file
from app.services import ai_service, vector_store, ocr_service

logger = logging.getLogger(__name__)


class DocumentService:
    """Orchestrates file upload, AI processing, and search."""

    def __init__(self, db: AsyncSession) -> None:
        self.db = db

    # ── Upload & Process ──────────────────────────────────────────────

    async def upload_and_process(
        self,
        file: UploadFile,
        machine_id: str | None = None,
        department: str | None = None,
        version: str | None = "1.0",
        tags: list[str] | None = None,
    ) -> Document:
        """Save uploaded file, then run AI pipeline: extract → OCR → classify → analyze → embed."""

        filename = file.filename or "unknown_file"
        content = await file.read()
        file_size = len(content)

        # Validate security
        validate_uploaded_file(filename, file_size)

        file_type, mime_type = ai_service.detect_file_type(filename)

        # Save file to disk
        upload_dir = Path(settings.UPLOAD_DIR)
        upload_dir.mkdir(parents=True, exist_ok=True)

        file_id = str(uuid.uuid4())
        safe_name = f"{file_id}_{filename}"
        storage_path = str(upload_dir / safe_name)

        with open(storage_path, "wb") as f:
            f.write(content)

        # Create database record
        doc = Document(
            id=file_id,
            machine_id=machine_id,
            filename=filename,
            file_type=file_type,
            file_size=file_size,
            storage_path=storage_path,
            mime_type=mime_type,
            department=department,
            version=version,
            tags=tags or [],
            processing_status=ProcessingStatus.PROCESSING.value,
        )
        self.db.add(doc)
        await self.db.flush()
        await self.db.refresh(doc)

        # Run AI pipeline
        try:
            # Step 1: Extract text (with OCR fallback)
            if file_type == "image":
                extracted_text = ocr_service.extract_ocr_text_from_image(storage_path)
            else:
                extracted_text = ai_service.extract_text(storage_path, file_type)
                if not extracted_text.strip() or len(extracted_text.strip()) < 30:
                    extracted_text = ocr_service.process_document_ocr(storage_path, file_type)

            if not extracted_text.strip():
                extracted_text = f"[File uploaded: {filename}] No text content could be extracted."

            doc.extracted_text = extracted_text

            # Step 2: Classify document
            category = await ai_service.classify_document(extracted_text)
            doc.document_category = category

            # Step 3: Generate summary
            summary = await ai_service.generate_summary(extracted_text)
            doc.ai_summary = summary

            # Step 4: Extract structured metadata
            metadata = await ai_service.extract_manufacturing_metadata(
                extracted_text, category
            )
            doc.ai_metadata = metadata

            # Step 5: Generate embeddings and store in vector DB
            chunks = ai_service.chunk_text(extracted_text)
            if chunks:
                embeddings = await ai_service.generate_embeddings(chunks)
                if embeddings and len(embeddings) == len(chunks):
                    vector_store.add_document_chunks(
                        doc_id=file_id,
                        chunks=chunks,
                        embeddings=embeddings,
                        metadata={
                            "filename": filename,
                            "category": category,
                        },
                    )

            doc.processing_status = ProcessingStatus.COMPLETED.value
            logger.info(f"Document processed successfully: {filename} → {category}")

        except Exception as e:
            logger.error(f"Document processing failed for {filename}: {e}")
            doc.processing_status = ProcessingStatus.FAILED.value
            doc.error_message = str(e)

        await self.db.flush()
        await self.db.refresh(doc)
        return doc

    # ── List Documents ────────────────────────────────────────────────

    async def get_all(
        self,
        *,
        category: str | None = None,
        status: str | None = None,
        machine_id: str | None = None,
        search: str | None = None,
    ) -> list[Document]:
        """Return all documents with optional filters."""
        stmt = select(Document).order_by(Document.created_at.desc())

        if category:
            stmt = stmt.where(Document.document_category == category)
        if status:
            stmt = stmt.where(Document.processing_status == status)
        if machine_id:
            stmt = stmt.where(Document.machine_id == machine_id)
        if search:
            pattern = f"%{search}%"
            stmt = stmt.where(
                Document.filename.ilike(pattern)
                | Document.ai_summary.ilike(pattern)
                | Document.document_category.ilike(pattern)
            )

        result = await self.db.execute(stmt)
        return list(result.scalars().all())

    # ── Get Single Document ───────────────────────────────────────────

    async def get_by_id(self, doc_id: str) -> Document | None:
        """Return a single document or None."""
        stmt = select(Document).where(Document.id == doc_id)
        result = await self.db.execute(stmt)
        return result.scalar_one_or_none()

    # ── Delete Document ───────────────────────────────────────────────

    async def delete(self, doc_id: str) -> bool:
        """Delete a document, its file on disk, and its vector embeddings."""
        doc = await self.get_by_id(doc_id)
        if doc is None:
            return False

        # Remove from vector store
        vector_store.delete_document_chunks(doc_id)

        # Remove file from disk
        try:
            if os.path.exists(doc.storage_path):
                os.remove(doc.storage_path)
        except OSError as e:
            logger.warning(f"Could not delete file {doc.storage_path}: {e}")

        await self.db.delete(doc)
        await self.db.flush()
        return True

    # ── Knowledge Base Stats ──────────────────────────────────────────

    async def get_stats(self) -> dict:
        """Return knowledge base statistics."""
        # Total count
        total_result = await self.db.execute(
            select(sa_func.count(Document.id))
        )
        total = total_result.scalar() or 0

        # By status
        status_result = await self.db.execute(
            select(Document.processing_status, sa_func.count(Document.id))
            .group_by(Document.processing_status)
        )
        status_counts = {row[0]: row[1] for row in status_result.all()}

        # By category
        category_result = await self.db.execute(
            select(Document.document_category, sa_func.count(Document.id))
            .where(Document.processing_status == ProcessingStatus.COMPLETED.value)
            .group_by(Document.document_category)
        )
        category_counts = {row[0]: row[1] for row in category_result.all()}

        return {
            "total_documents": total,
            "completed": status_counts.get(ProcessingStatus.COMPLETED.value, 0),
            "processing": status_counts.get(ProcessingStatus.PROCESSING.value, 0),
            "failed": status_counts.get(ProcessingStatus.FAILED.value, 0),
            "categories": category_counts,
        }

    # ── Semantic Search ───────────────────────────────────────────────

    async def semantic_search(self, query: str, top_k: int = 5) -> dict:
        """Perform semantic search across all documents."""
        # Generate query embedding
        query_embeddings = await ai_service.generate_embeddings([query])
        if not query_embeddings:
            return {
                "query": query,
                "results": [],
                "ai_answer": "Could not process search query.",
            }

        # Search vector store
        hits = vector_store.search_similar(query_embeddings[0], top_k=top_k)

        # Enrich results with document info
        results = []
        context_chunks = []
        seen_docs = set()

        for hit in hits:
            doc_id = hit["document_id"]

            # Get document details from DB
            doc = await self.get_by_id(doc_id)
            if doc:
                context_chunks.append(
                    {
                        "text": hit["text"],
                        "filename": doc.filename,
                        "category": doc.document_category,
                    }
                )

                # Deduplicate results by document
                if doc_id not in seen_docs:
                    seen_docs.add(doc_id)
                    results.append(
                        {
                            "document_id": doc_id,
                            "filename": doc.filename,
                            "document_category": doc.document_category,
                            "relevance_score": hit["relevance_score"],
                            "matched_text": hit["text"][:500],
                            "ai_summary": doc.ai_summary,
                        }
                    )

        # Generate AI answer from context
        ai_answer = await ai_service.generate_search_answer(query, context_chunks)

        return {
            "query": query,
            "results": results,
            "ai_answer": ai_answer,
        }

    # ── AI Chat ───────────────────────────────────────────────────────

    async def chat(self, message: str) -> dict:
        """AI chat with RAG — retrieve relevant docs and generate response."""
        # Generate message embedding for context retrieval
        msg_embeddings = await ai_service.generate_embeddings([message])

        context_chunks = []
        sources = []

        if msg_embeddings:
            hits = vector_store.search_similar(msg_embeddings[0], top_k=5)
            seen_docs = set()

            for hit in hits:
                doc_id = hit["document_id"]
                context_chunks.append(
                    {
                        "text": hit["text"],
                        "filename": hit.get("filename", ""),
                    }
                )

                if doc_id not in seen_docs:
                    seen_docs.add(doc_id)
                    doc = await self.get_by_id(doc_id)
                    if doc:
                        sources.append(
                            {
                                "document_id": doc_id,
                                "filename": doc.filename,
                                "document_category": doc.document_category,
                                "matched_text": hit["text"][:300],
                            }
                        )

        # Generate chat response
        answer = await ai_service.generate_chat_response(message, context_chunks)

        return {
            "answer": answer,
            "sources": sources,
        }
