"""AI Service for CastCare using Google Gemini API with local fallback capabilities.

Handles document text extraction, classification, summary generation,
structured manufacturing metadata extraction, vector embeddings, RAG search, and chat.
Strictly restricted to enterprise knowledge base documents ONLY.
"""

import hashlib
import json
import logging
import math
import re
from io import BytesIO
from pathlib import Path

from google import genai
from google.genai import types

from app.config import settings

logger = logging.getLogger(__name__)

# Lazy initialized client
_client: genai.Client | None = None


def _get_client() -> genai.Client | None:
    global _client
    if _client is None:
        key = settings.GEMINI_API_KEY.strip()
        if not key or key.startswith("AQ.") or "your-gemini" in key:
            logger.warning("GEMINI_API_KEY is placeholder or not configured. Using local AI engine fallback.")
            return None
        try:
            _client = genai.Client(api_key=key)
        except Exception as e:
            logger.error(f"Failed to initialize Gemini Client: {e}")
            return None
    return _client


# ── File Type Detection & Text Extraction ────────────────────────────────────


def detect_file_type(filename: str) -> tuple[str, str]:
    """Detect file type and MIME type from filename extension."""
    ext = "." + filename.rsplit(".", 1)[-1].lower() if "." in filename else ""

    mime_types = {
        ".pdf": ("pdf", "application/pdf"),
        ".doc": ("doc", "application/msword"),
        ".docx": ("docx", "application/vnd.openxmlformats-officedocument.wordprocessingml.document"),
        ".xls": ("xls", "application/vnd.ms-excel"),
        ".xlsx": ("xlsx", "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"),
        ".csv": ("csv", "text/csv"),
        ".ppt": ("ppt", "application/vnd.ms-powerpoint"),
        ".pptx": ("pptx", "application/vnd.openxmlformats-officedocument.presentationml.presentation"),
        ".txt": ("text", "text/plain"),
        ".log": ("text", "text/plain"),
        ".jpg": ("image", "image/jpeg"),
        ".jpeg": ("image", "image/jpeg"),
        ".png": ("image", "image/png"),
        ".bmp": ("image", "image/bmp"),
        ".dwg": ("cad", "application/acad"),
        ".dxf": ("cad", "image/vnd.dxf"),
    }

    return mime_types.get(ext, ("text", "text/plain"))


def extract_text_from_pdf(file_path: str) -> str:
    """Extract text from a PDF file using PyPDF2."""
    try:
        import PyPDF2

        text = ""
        with open(file_path, "rb") as f:
            reader = PyPDF2.PdfReader(f)
            for page in reader.pages:
                text += (page.extract_text() or "") + "\n"
        return text.strip()
    except Exception as e:
        logger.error(f"PDF extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_docx(file_path: str) -> str:
    """Extract text from a DOCX file using python-docx."""
    try:
        import docx

        doc = docx.Document(file_path)
        full_text = []
        for para in doc.paragraphs:
            if para.text.strip():
                full_text.append(para.text.strip())
        for table in doc.tables:
            for row in table.rows:
                row_text = [cell.text.strip() for cell in row.cells if cell.text.strip()]
                if row_text:
                    full_text.append(" | ".join(row_text))
        return "\n".join(full_text)
    except Exception as e:
        logger.error(f"DOCX extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_xlsx(file_path: str) -> str:
    """Extract text from an XLSX/XLS file using openpyxl."""
    try:
        import openpyxl

        wb = openpyxl.load_workbook(file_path, data_only=True)
        text_lines = []
        for sheet_name in wb.sheetnames:
            sheet = wb[sheet_name]
            text_lines.append(f"--- Sheet: {sheet_name} ---")
            for row in sheet.iter_rows(values_only=True):
                row_vals = [str(val).strip() for val in row if val is not None]
                if row_vals:
                    text_lines.append(" | ".join(row_vals))
        return "\n".join(text_lines)
    except Exception as e:
        logger.error(f"XLSX extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_csv(file_path: str) -> str:
    """Extract text from a CSV file."""
    try:
        import csv

        text_lines = []
        with open(file_path, "r", encoding="utf-8", errors="ignore") as f:
            reader = csv.reader(f)
            for row in reader:
                if row:
                    text_lines.append(" | ".join(row))
        return "\n".join(text_lines)
    except Exception as e:
        logger.error(f"CSV extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_pptx(file_path: str) -> str:
    """Extract text from a PPTX file using python-pptx."""
    try:
        import pptx

        prs = pptx.Presentation(file_path)
        text_runs = []
        for i, slide in enumerate(prs.slides):
            text_runs.append(f"--- Slide {i+1} ---")
            for shape in slide.shapes:
                if hasattr(shape, "text") and shape.text.strip():
                    text_runs.append(shape.text.strip())
        return "\n".join(text_runs)
    except Exception as e:
        logger.error(f"PPTX extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_txt(file_path: str) -> str:
    """Extract text from a plain TXT/LOG file."""
    try:
        with open(file_path, "r", encoding="utf-8", errors="ignore") as f:
            return f.read().strip()
    except Exception as e:
        logger.error(f"TXT extraction failed for {file_path}: {e}")
        return ""


def extract_text_from_image(file_path: str) -> str:
    """Extract text/OCR from an image using Gemini Vision or fallback."""
    client = _get_client()
    if client:
        try:
            from PIL import Image

            img = Image.open(file_path)
            img_bytes = BytesIO()
            img.save(img_bytes, format=img.format or "PNG")
            img_bytes.seek(0)

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=[
                    types.Part.from_bytes(
                        data=img_bytes.read(),
                        mime_type=f"image/{(img.format or 'png').lower()}",
                    ),
                    "Extract all text, table data, diagram notes, numbers, and annotations. Return the complete extracted text.",
                ],
            )
            if response.text:
                return response.text.strip()
        except Exception as e:
            logger.error(f"Image OCR via Gemini failed: {e}")

    filename = Path(file_path).name
    return f"[Image document: {filename}] Text OCR requires Gemini API key."


def extract_text(file_path: str, file_type: str) -> str:
    """Route to the appropriate text extractor based on file type."""
    extractors = {
        "pdf": extract_text_from_pdf,
        "docx": extract_text_from_docx,
        "doc": extract_text_from_docx,
        "xlsx": extract_text_from_xlsx,
        "xls": extract_text_from_xlsx,
        "csv": extract_text_from_csv,
        "pptx": extract_text_from_pptx,
        "ppt": extract_text_from_pptx,
        "text": extract_text_from_txt,
    }

    extractor = extractors.get(file_type)
    if extractor:
        return extractor(file_path)
    return extract_text_from_txt(file_path)


# ── Text Chunking ────────────────────────────────────────────────────────────


def chunk_text(text: str, chunk_size: int = 500, overlap: int = 50) -> list[str]:
    """Split document text into overlapping chunks for embedding storage."""
    if not text or not text.strip():
        return []

    # Split by double newlines (paragraphs) first
    paragraphs = [p.strip() for p in text.split("\n\n") if p.strip()]
    if not paragraphs:
        paragraphs = [text.strip()]

    chunks = []
    current_chunk = ""

    for p in paragraphs:
        if len(current_chunk) + len(p) + 2 <= chunk_size:
            current_chunk = f"{current_chunk}\n\n{p}".strip()
        else:
            if current_chunk:
                chunks.append(current_chunk)
            if len(p) > chunk_size:
                # Break huge paragraph into fixed slices
                for i in range(0, len(p), chunk_size - overlap):
                    chunks.append(p[i : i + chunk_size])
                current_chunk = ""
            else:
                current_chunk = p

    if current_chunk:
        chunks.append(current_chunk)

    return chunks


# ── AI Classification & Analysis ─────────────────────────────────────────────


CATEGORY_LIST = [
    "Production Report",
    "Quality Report",
    "Maintenance Log",
    "Standard Operating Procedure",
    "Material Test Certificate",
    "Chemical Composition Report",
    "Hardness Test Report",
    "Sand Testing Report",
    "Furnace Log Sheet",
    "Melting Record",
    "Shift Report",
    "Safety Document",
    "Purchase Order",
    "Vendor Document",
    "Customer Specification",
    "Machine Manual",
    "Inspection Report",
    "Heat Treatment Report",
    "Engineering Drawing",
    "General Document",
]


async def classify_document(text: str) -> str:
    """Classify the document into a manufacturing category using Gemini or keyword heuristics."""
    if not text.strip():
        return "General Document"

    client = _get_client()
    if client:
        try:
            prompt = f"""You are an AI assistant for a cast iron manufacturing company.
Classify this document into EXACTLY ONE of these categories:
{json.dumps(CATEGORY_LIST)}

Document text (first 3000 chars):
\"\"\"
{text[:3000]}
\"\"\"

Return ONLY the category name, nothing else."""

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=prompt,
            )
            category = (response.text or "").strip().strip('"').strip("'")

            if category in CATEGORY_LIST:
                return category
            for cat in CATEGORY_LIST:
                if cat.lower() in category.lower() or category.lower() in cat.lower():
                    return cat
        except Exception as e:
            logger.error(f"Document classification via Gemini failed: {e}")

    # Local Rule-Based Heuristic Classification
    t_lower = text.lower()
    if "rejection rate" in t_lower or "defect" in t_lower or "shrinkage" in t_lower or "hardness" in t_lower:
        return "Quality Report"
    if "chemical composition" in t_lower or "carbon (c)" in t_lower or "silicon (si)" in t_lower:
        return "Chemical Composition Report"
    if "maintenance" in t_lower or "hydraulic" in t_lower or "breakdown" in t_lower or "repair" in t_lower:
        return "Maintenance Log"
    if "furnace" in t_lower or "melting" in t_lower or "heat number" in t_lower:
        return "Furnace Log Sheet"
    if "part name" in t_lower or "production" in t_lower or "batch" in t_lower:
        return "Production Report"

    return "Inspection Report" if "inspection" in t_lower else "General Document"


async def generate_summary(text: str) -> str:
    """Generate a concise summary of the document using Gemini or local structured extraction."""
    if not text.strip():
        return "No content to summarize."

    client = _get_client()
    if client:
        try:
            prompt = f"""You are an AI assistant for a cast iron manufacturing company (CastCare).
Generate a concise but comprehensive summary (3-5 sentences) of this manufacturing document.
Focus on key information like part names, machine names, test results, dates, and important findings.

Document text (first 5000 chars):
\"\"\"
{text[:5000]}
\"\"\"

Return ONLY the summary, no headers or formatting."""

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=prompt,
            )
            if response.text and response.text.strip():
                return response.text.strip()
        except Exception as e:
            logger.error(f"Summary generation via Gemini failed: {e}")

    # Local Smart Summary Generator
    lines = [line.strip() for line in text.split("\n") if line.strip()]
    important = []
    for line in lines:
        if any(k in line.lower() for k in ["part name", "date", "plant", "furnace", "rejection", "defect", "root cause", "hardness", "maintenance", "repair", "composition", "heat number"]):
            important.append(line)
        if len(important) >= 6:
            break

    if important:
        return "Manufacturing summary: " + " | ".join(important)
    
    first_lines = lines[:4]
    return "Summary: " + " ".join(first_lines) if first_lines else text[:300]


async def extract_manufacturing_metadata(text: str, category: str) -> dict:
    """Extract structured manufacturing metadata using Gemini or local regex parsing."""
    if not text.strip():
        return {}

    client = _get_client()
    if client:
        try:
            prompt = f"""You are an AI assistant for a cast iron manufacturing company (CastCare).
This document is classified as: "{category}"

Extract ALL relevant structured information from this document as a JSON object.
Include any of these fields that are found (skip fields not present):

Production: part_name, part_number, drawing_number, batch_number, heat_number,
  pattern_number, machine_used, furnace_number, shift_details, operator_name,
  production_date, production_quantity

Material: material_grade, chemical_composition (with C%, Si%, Mn%, S%, P%),
  alloy_composition

Quality: inspection_results, defects_found, rejection_reasons,
  dimensional_inspection, hardness_values, tensile_strength, surface_finish,
  quality_status

Maintenance: machine_name, breakdown_details, root_cause, maintenance_date,
  spare_parts_changed, repair_cost, downtime, next_maintenance

Safety: safety_instructions, ppe_requirements, hazards, emergency_procedures

General: document_date, author, department, related_machines, related_products,
  key_findings, recommendations

Document text (first 6000 chars):
\"\"\"
{text[:6000]}
\"\"\"

Return ONLY valid JSON, no markdown formatting, no code blocks."""

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=prompt,
            )

            raw = (response.text or "{}").strip()
            if raw.startswith("```"):
                lines = raw.split("\n")
                raw = "\n".join(lines[1:-1]) if len(lines) > 2 else "{}"
            return json.loads(raw)
        except Exception as e:
            logger.error(f"Metadata extraction via Gemini failed: {e}")

    # Local Regex Metadata Extractor Fallback
    meta = {}
    patterns = {
        "part_name": r"Part Name:\s*(.*)",
        "part_number": r"Part Number:\s*(.*)",
        "drawing_number": r"Drawing Number:\s*(.*)",
        "heat_number": r"Heat Number:\s*(.*)",
        "batch_number": r"Batch Number:\s*(.*)",
        "material_grade": r"Material Grade:\s*(.*)",
        "rejection_rate": r"Rejection Rate:\s*(.*)",
        "defects_found": r"Primary Defect Found:\s*(.*)",
        "root_cause": r"Root Cause:\s*(.*)",
        "hardness_values": r"Hardness Values:\s*(.*)",
        "tensile_strength": r"Tensile Strength:\s*(.*)",
        "spare_parts_changed": r"Spare Parts Changed:\s*(.*)",
        "repair_cost": r"Repair Cost:\s*(.*)",
    }

    for key, pat in patterns.items():
        match = re.search(pat, text, re.IGNORECASE)
        if match:
            meta[key] = match.group(1).strip()

    return meta


# ── Embeddings & Local Vector Hashing ─────────────────────────────────────────


def _generate_local_embedding(text: str, dim: int = 768) -> list[float]:
    """Generate a deterministic 768-dim normalized term-frequency hash vector.

    Ensures cosine similarity works locally offline without an external embedding API.
    """
    vec = [0.0] * dim
    words = re.findall(r"\w+", text.lower())
    if not words:
        return vec

    for word in words:
        # Hash word to index 0..dim-1
        idx = int(hashlib.md5(word.encode("utf-8")).hexdigest(), 16) % dim
        vec[idx] += 1.0

    # L2 normalize
    norm = math.sqrt(sum(x * x for x in vec))
    if norm > 0:
        vec = [round(x / norm, 6) for x in vec]

    return vec


async def generate_embedding(text: str) -> list[float]:
    """Generate a vector embedding using Google Gemini Embedding API or local hash fallback."""
    if not text.strip():
        return [0.0] * 768

    client = _get_client()
    if client:
        for model_name in ["text-embedding-004", "models/text-embedding-004", "text-embedding-001"]:
            try:
                response = client.models.embed_content(
                    model=model_name,
                    contents=text[:2000],
                )
                if response.embedding and response.embedding.values:
                    return list(response.embedding.values)
            except Exception as e:
                logger.debug(f"Embedding with model {model_name} failed: {e}")
                continue

    # Deterministic local vector fallback
    return _generate_local_embedding(text)


async def generate_embeddings(texts: list[str]) -> list[list[float]]:
    """Generate vector embeddings for a list of text strings."""
    res = []
    for t in texts:
        emb = await generate_embedding(t)
        res.append(emb)
    return res


# ── Semantic Search & Chat (STRICT ENTERPRISE CLOSED DOMAIN) ──────────────────


async def generate_search_answer(query: str, context_chunks: list[dict]) -> str:
    """Generate a search answer using strict RAG from retrieved context."""
    no_info_msg = f"No information about '{query}' exists in the company's knowledge base."

    if not context_chunks:
        return no_info_msg

    client = _get_client()
    if client:
        try:
            context = "\n\n---\n\n".join(
                f"[Source Document: {c.get('filename', 'Unknown')} | Category: {c.get('category', 'Unknown')}]\n{c.get('text', '')}"
                for c in context_chunks
            )

            prompt = f"""CRITICAL ENTERPRISE RULE:
You are CastCare Private AI, a strictly closed-domain assistant ONLY for the uploaded manufacturing documents of CastCare.
You are strictly forbidden from answering off-topic questions, web queries, celebrities, public figures, history, or general world knowledge.

STRICT INSTRUCTIONS:
1. ONLY answer questions using the facts provided in the Context below.
2. If the user's question asks about something NOT present in the provided context, reply with EXACTLY: "{no_info_msg}"
3. Cite the exact source document filename(s).

User Question: {query}

Context from uploaded company documents:
\"\"\"
{context[:8000]}
\"\"\"

Answer:"""

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=prompt,
            )
            if response.text and response.text.strip():
                return response.text.strip()
        except Exception as e:
            logger.error(f"Search answer via Gemini failed: {e}")

    # Local Direct Synthesis Fallback
    return _synthesize_local_answer(query, context_chunks)


async def generate_chat_response(message: str, context_chunks: list[dict]) -> str:
    """Generate a chat response using strict closed-domain RAG."""
    no_info_msg = f"I couldn't find information related to '{message}' in the company's knowledge base. Please upload the relevant document or contact the appropriate department."

    if not context_chunks:
        return no_info_msg

    client = _get_client()
    if client:
        try:
            context = "\n\n---\n\n".join(
                f"[Source Document: {c.get('filename', 'Unknown')}]\n{c.get('text', '')}"
                for c in context_chunks
            )

            prompt = f"""CRITICAL ENTERPRISE RULE:
You are CastCare Private AI, a strictly closed-domain assistant ONLY for the uploaded manufacturing documents of CastCare.
You are strictly forbidden from answering off-topic questions, web queries, celebrities, public figures, history, or general world knowledge.

STRICT INSTRUCTIONS:
1. ONLY answer questions using the facts provided in the Context below.
2. If the user's question asks about something NOT present in the provided context, reply with EXACTLY: "{no_info_msg}"
3. Cite the exact source document filename(s).

User Message: {message}

Context from uploaded company documents:
\"\"\"
{context[:8000]}
\"\"\"

Answer:"""

            response = client.models.generate_content(
                model="gemini-3.6-flash",
                contents=prompt,
            )
            if response.text and response.text.strip():
                return response.text.strip()
        except Exception as e:
            logger.error(f"Chat response via Gemini failed: {e}")

    # Local Direct Synthesis Fallback
    return _synthesize_local_answer(message, context_chunks)


def _synthesize_local_answer(query: str, context_chunks: list[dict]) -> str:
    """Extract and format matching lines directly from context chunks locally."""
    q_words = [w.lower() for w in re.findall(r"\w+", query) if len(w) > 2]
    matched_lines = []
    source_files = set()

    for c in context_chunks:
        filename = c.get("filename") or c.get("source") or "Uploaded Document"
        text = c.get("text", "")
        for line in text.split("\n"):
            line_str = line.strip()
            if not line_str:
                continue
            line_lower = line_str.lower()
            if any(qw in line_lower for qw in q_words) or len(q_words) == 0:
                matched_lines.append(line_str)
                source_files.add(filename)

    if not matched_lines:
        # Include full chunk if line filtering was too strict
        for c in context_chunks:
            filename = c.get("filename") or "Uploaded Document"
            matched_lines.append(c.get("text", ""))
            source_files.add(filename)

    sources_str = ", ".join(source_files) if source_files else "Enterprise Knowledge Base"
    content = "\n".join(matched_lines[:15])

    return f"Based on {sources_str}:\n\n{content}"
