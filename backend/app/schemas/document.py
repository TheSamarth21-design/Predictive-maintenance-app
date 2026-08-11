"""Pydantic schemas for Knowledge Base document operations."""

from datetime import datetime
from typing import Any

from pydantic import BaseModel, ConfigDict, Field


# ── Document Schemas ──────────────────────────────────────────────────────────


class DocumentRead(BaseModel):
    """Full document representation returned from the API."""

    model_config = ConfigDict(from_attributes=True)

    id: str
    machine_id: str | None = None
    filename: str
    file_type: str
    file_size: int
    mime_type: str | None = None
    document_category: str
    extracted_text: str | None = None
    ai_summary: str | None = None
    ai_metadata: dict[str, Any] | None = None
    processing_status: str
    error_message: str | None = None
    uploaded_by: str
    created_at: datetime
    updated_at: datetime


class DocumentListResponse(BaseModel):
    """Wraps a list of documents with a total count."""

    count: int
    documents: list[DocumentRead]


class DocumentStatsResponse(BaseModel):
    """Knowledge Base statistics."""

    total_documents: int = 0
    completed: int = 0
    processing: int = 0
    failed: int = 0
    categories: dict[str, int] = Field(default_factory=dict)


# ── Search Schemas ────────────────────────────────────────────────────────────


class SearchRequest(BaseModel):
    """Semantic search query."""

    query: str = Field(..., min_length=1, max_length=2000)
    top_k: int = Field(5, ge=1, le=20)


class SearchResultItem(BaseModel):
    """A single search result with source citation."""

    document_id: str
    filename: str
    document_category: str
    relevance_score: float
    matched_text: str
    ai_summary: str | None = None


class SearchResponse(BaseModel):
    """Search results wrapper."""

    query: str
    results: list[SearchResultItem]
    ai_answer: str


# ── Chat Schemas ──────────────────────────────────────────────────────────────


class ChatRequest(BaseModel):
    """AI chat message."""

    message: str = Field(..., min_length=1, max_length=5000)


class ChatSource(BaseModel):
    """Source document referenced in chat answer."""

    document_id: str
    filename: str
    document_category: str
    matched_text: str


class ChatResponse(BaseModel):
    """AI chat response with source citations."""

    answer: str
    sources: list[ChatSource]
