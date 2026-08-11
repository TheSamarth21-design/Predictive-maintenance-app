"""CastCare API — FastAPI application entry point."""

from contextlib import asynccontextmanager
from collections.abc import AsyncGenerator

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.config import settings
from app.database import init_db
from app.routers import machines, documents, maintenance, spare_parts, search, vendors


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncGenerator[None, None]:
    """Startup: create tables & upload dir.  Shutdown: no-op for now."""
    await init_db()
    # Ensure upload directory exists
    import os
    os.makedirs(settings.UPLOAD_DIR, exist_ok=True)
    yield


app = FastAPI(
    title=settings.APP_TITLE,
    version=settings.APP_VERSION,
    lifespan=lifespan,
)

# ── CORS ──────────────────────────────────────────────────────────────────────
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)

# ── Routers ───────────────────────────────────────────────────────────────────
app.include_router(machines.router, prefix="/api/v1")
app.include_router(documents.router, prefix="/api/v1")
app.include_router(maintenance.router, prefix="/api/v1")
app.include_router(spare_parts.router, prefix="/api/v1")
app.include_router(search.router, prefix="/api/v1")
app.include_router(vendors.router)


# ── Serve Built Web App ───────────────────────────────────────────
import os
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse

web_build_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "frontend", "foundry_floor", "build", "web"))
if os.path.exists(web_build_dir):
    app.mount("/assets", StaticFiles(directory=os.path.join(web_build_dir, "assets")), name="assets")

    @app.get("/{full_path:path}", include_in_schema=False)
    async def serve_spa(full_path: str):
        file_path = os.path.join(web_build_dir, full_path)
        if os.path.isfile(file_path):
            return FileResponse(file_path)
        return FileResponse(os.path.join(web_build_dir, "index.html"))


