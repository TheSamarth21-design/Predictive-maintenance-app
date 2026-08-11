"""REST API endpoints for AI Knowledge Base operations."""

from fastapi import APIRouter, Depends, HTTPException, UploadFile, status
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.document import (
    ChatRequest,
    ChatResponse,
    DocumentListResponse,
    DocumentRead,
    DocumentStatsResponse,
    SearchRequest,
    SearchResponse,
)
from app.services.document_service import DocumentService

router = APIRouter(prefix="/knowledge", tags=["AI Knowledge Base"])


def _service(db: AsyncSession = Depends(get_db)) -> DocumentService:
    return DocumentService(db)


# ── Upload Document ───────────────────────────────────────────────────────────


ALLOWED_EXTENSIONS = {
    ".pdf", ".doc", ".docx", ".xls", ".xlsx", ".csv",
    ".ppt", ".pptx", ".txt", ".log",
    ".jpg", ".jpeg", ".png", ".bmp",
    ".dwg", ".dxf",
}


@router.post("/upload", response_model=DocumentRead, status_code=status.HTTP_201_CREATED)
async def upload_document(
    file: UploadFile,
    machine_id: str | None = None,
    svc: DocumentService = Depends(_service),
) -> DocumentRead:
    """Upload a manufacturing document for AI analysis.

    Supported formats: PDF, DOC/DOCX, XLS/XLSX, CSV, PPT/PPTX, TXT, Images (JPG/PNG).
    The AI will automatically detect the document type, extract text, classify it,
    generate a summary, and extract structured manufacturing metadata.
    """
    filename = file.filename or "unknown"
    ext = "." + filename.rsplit(".", 1)[-1].lower() if "." in filename else ""

    if ext not in ALLOWED_EXTENSIONS:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"File type '{ext}' is not supported. Allowed: {', '.join(sorted(ALLOWED_EXTENSIONS))}",
        )

    # 50MB max file size
    content = await file.read()
    if len(content) > 50 * 1024 * 1024:
        raise HTTPException(
            status_code=status.HTTP_413_REQUEST_ENTITY_TOO_LARGE,
            detail="File size exceeds 50MB limit.",
        )
    # Reset file position after reading for size check
    await file.seek(0)

    doc = await svc.upload_and_process(file, machine_id=machine_id)
    return DocumentRead.model_validate(doc)


# ── List Documents ────────────────────────────────────────────────────────────


@router.get("/documents", response_model=DocumentListResponse)
async def list_documents(
    category: str | None = None,
    status_filter: str | None = None,
    machine_id: str | None = None,
    search: str | None = None,
    svc: DocumentService = Depends(_service),
) -> DocumentListResponse:
    """List all uploaded documents with optional filters."""
    docs = await svc.get_all(
        category=category,
        status=status_filter,
        machine_id=machine_id,
        search=search,
    )
    return DocumentListResponse(
        count=len(docs),
        documents=[DocumentRead.model_validate(d) for d in docs],
    )


# ── Get Document Detail ──────────────────────────────────────────────────────


@router.get("/documents/{doc_id}", response_model=DocumentRead)
async def get_document(
    doc_id: str,
    svc: DocumentService = Depends(_service),
) -> DocumentRead:
    """Return a single document with its AI analysis results."""
    doc = await svc.get_by_id(doc_id)
    if doc is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Document {doc_id} not found.",
        )
    return DocumentRead.model_validate(doc)


# ── Delete Document ───────────────────────────────────────────────────────────


@router.delete("/documents/{doc_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_document(
    doc_id: str,
    svc: DocumentService = Depends(_service),
) -> None:
    """Delete a document, its file, and its vector embeddings."""
    deleted = await svc.delete(doc_id)
    if not deleted:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Document {doc_id} not found.",
        )


# ── Knowledge Base Stats ─────────────────────────────────────────────────────


@router.get("/stats", response_model=DocumentStatsResponse)
async def knowledge_stats(
    svc: DocumentService = Depends(_service),
) -> DocumentStatsResponse:
    """Return knowledge base statistics (total docs, by category, etc.)."""
    stats = await svc.get_stats()
    return DocumentStatsResponse(**stats)


# ── Semantic Search ───────────────────────────────────────────────────────────


@router.post("/search", response_model=SearchResponse)
async def semantic_search(
    body: SearchRequest,
    svc: DocumentService = Depends(_service),
) -> SearchResponse:
    """Search the knowledge base using natural language.

    Example queries:
    - "Which machine has the highest downtime?"
    - "Show all reports related to shrinkage defects"
    - "What causes porosity in FG260 castings?"
    """
    result = await svc.semantic_search(query=body.query, top_k=body.top_k)
    return SearchResponse(**result)


# ── AI Chat ───────────────────────────────────────────────────────────────────


@router.post("/chat", response_model=ChatResponse)
async def ai_chat(
    body: ChatRequest,
    svc: DocumentService = Depends(_service),
) -> ChatResponse:
    """Chat with the AI assistant about manufacturing knowledge.

    The AI uses RAG (Retrieval-Augmented Generation) to answer
    questions based on uploaded documents.

    Example messages:
    - "Explain the casting process for Brake Drum"
    - "What are the reasons for shrinkage defects?"
    - "Show inspection report of Batch 245"
    """
    result = await svc.chat(message=body.message)
    return ChatResponse(**result)
