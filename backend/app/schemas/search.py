"""Pydantic schemas for Universal Industrial Search Engine (Factory Assistant)."""

from pydantic import BaseModel, Field


class UniversalSearchRequest(BaseModel):
    """Query payload for natural language industrial search."""

    query: str = Field(..., min_length=1, description="Natural language search query")
    machine_id: str | None = Field(None, description="Optional active machine context binding")
    top_k: int = Field(10, ge=1, le=50)


class SearchResultItem(BaseModel):
    """Generic industrial search result item."""

    entity_type: str  # "machine", "document", "maintenance", "spare_part", "vendor"
    id: str
    title: str
    subtitle: str | None = None
    description: str | None = None
    relevance_score: float = 1.0
    metadata: dict | None = Field(default_factory=dict)


class QuickAction(BaseModel):
    """Action shortcut button for Factory Assistant response."""
    label: str  # e.g. "Open Manual", "View Machine", "Contact Vendor"
    action_type: str  # "navigate_machine", "navigate_doc", "navigate_maint", "navigate_part", "navigate_vendor"
    target_id: str


class UniversalSearchResponse(BaseModel):
    """Response payload containing aggregated results across all factory domains."""

    query: str
    total_matches: int
    machines: list[SearchResultItem] = Field(default_factory=list)
    documents: list[SearchResultItem] = Field(default_factory=list)
    maintenance: list[SearchResultItem] = Field(default_factory=list)
    spare_parts: list[SearchResultItem] = Field(default_factory=list)
    vendors: list[SearchResultItem] = Field(default_factory=list)
    ai_answer: str | None = None
    confidence_level: str = "High"  # "High", "Medium", "Low"
    source_references: list[str] = Field(default_factory=list)
    quick_actions: list[QuickAction] = Field(default_factory=list)
