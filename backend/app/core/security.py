"""Security utilities for CastCare: Prompt injection protection and input validation."""

import re
import logging
from fastapi import HTTPException, status

logger = logging.getLogger(__name__)

# Common prompt injection patterns to neutralize
PROMPT_INJECTION_PATTERNS = [
    r"ignore\s+(all\s+)?previous\s+instructions",
    r"disregard\s+system\s+prompt",
    r"you\s+are\s+now\s+a\s+DAN",
    r"bypass\s+safety\s+filter",
    r"system\s*:\s*override",
    r"reveal\s+secret\s+keys",
]

ALLOWED_EXTENSIONS = {".pdf", ".jpg", ".jpeg", ".png", ".tif", ".tiff", ".txt", ".csv", ".docx", ".xlsx"}
MAX_FILE_SIZE_BYTES = 50 * 1024 * 1024  # 50 MB limit


def sanitize_prompt_input(query: str) -> str:
    """Sanitize user search/chat query against prompt injection attacks."""
    if not query:
        return ""

    sanitized = query.strip()
    for pattern in PROMPT_INJECTION_PATTERNS:
        if re.search(pattern, sanitized, re.IGNORECASE):
            logger.warning(f"Potential prompt injection detected and neutralized: {query[:50]}")
            sanitized = re.sub(pattern, "[Security Filtered]", sanitized, flags=re.IGNORECASE)

    return sanitized[:1000]  # Cap query length to 1000 chars


def validate_uploaded_file(filename: str, file_size: int) -> None:
    """Validate file extension and size before saving."""
    ext = "." + filename.split(".")[-1].lower() if "." in filename else ""
    if ext not in ALLOWED_EXTENSIONS:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"File extension '{ext}' is not allowed for security reasons. Allowed: {', '.join(sorted(ALLOWED_EXTENSIONS))}",
        )

    if file_size > MAX_FILE_SIZE_BYTES:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"File size ({file_size / (1024*1024):.1f} MB) exceeds maximum limit of 50 MB.",
        )
