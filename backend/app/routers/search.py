"""REST API endpoint for Google-like Universal Industrial Search Engine."""

from fastapi import APIRouter, Depends
from sqlalchemy.ext.asyncio import AsyncSession

from app.database import get_db
from app.schemas.search import UniversalSearchRequest, UniversalSearchResponse
from app.services.search_service import SearchService

router = APIRouter(prefix="/search", tags=["Industrial Search Engine"])


def _service(db: AsyncSession = Depends(get_db)) -> SearchService:
    return SearchService(db)


@router.post("/universal", response_model=UniversalSearchResponse)
async def universal_industrial_search(
    body: UniversalSearchRequest,
    svc: SearchService = Depends(_service),
) -> UniversalSearchResponse:
    """Perform Google-like search across Machines, Documents, Maintenance, and Spare Parts.

    Example queries:
    - "CT07"
    - "hydraulic pump maintenance"
    - "bearing 6205"
    - "oil replacement schedule"
    - "shrinkage defect"
    """
    return await svc.universal_search(query=body.query, machine_id=body.machine_id, top_k=body.top_k)
