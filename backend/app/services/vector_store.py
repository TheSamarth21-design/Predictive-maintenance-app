"""Simple local vector store for semantic document search.

Uses a JSON file to persist embeddings and cosine similarity for search.
Replaces ChromaDB to avoid grpc DLL issues on Windows.
"""

import json
import logging
import math
from pathlib import Path

from app.config import settings

logger = logging.getLogger(__name__)

_store_data: dict | None = None
_store_path: Path | None = None


def _get_store() -> dict:
    """Lazy-load the vector store from disk."""
    global _store_data, _store_path
    if _store_data is None:
        _store_path = Path(settings.CHROMA_DIR) / "vectors.json"
        _store_path.parent.mkdir(parents=True, exist_ok=True)
        if _store_path.exists():
            try:
                with open(_store_path, "r") as f:
                    _store_data = json.load(f)
                logger.info(
                    f"Loaded {len(_store_data.get('chunks', []))} vectors from disk"
                )
            except Exception:
                _store_data = {"chunks": []}
        else:
            _store_data = {"chunks": []}
    return _store_data


def _save_store() -> None:
    """Persist the vector store to disk."""
    global _store_data, _store_path
    if _store_data is not None and _store_path is not None:
        with open(_store_path, "w") as f:
            json.dump(_store_data, f)


def _cosine_similarity(a: list[float], b: list[float]) -> float:
    """Compute cosine similarity between two vectors."""
    dot = sum(x * y for x, y in zip(a, b))
    norm_a = math.sqrt(sum(x * x for x in a))
    norm_b = math.sqrt(sum(x * x for x in b))
    if norm_a == 0 or norm_b == 0:
        return 0.0
    return dot / (norm_a * norm_b)


def add_document_chunks(
    doc_id: str,
    chunks: list[str],
    embeddings: list[list[float]],
    metadata: dict,
) -> None:
    """Store document text chunks and their embeddings."""
    if not chunks or not embeddings:
        logger.warning(f"No chunks/embeddings to store for document {doc_id}")
        return

    store = _get_store()

    for i, (chunk, embedding) in enumerate(zip(chunks, embeddings)):
        store["chunks"].append(
            {
                "id": f"{doc_id}_chunk_{i}",
                "document_id": doc_id,
                "text": chunk,
                "embedding": embedding,
                "filename": metadata.get("filename", ""),
                "category": metadata.get("category", ""),
                "chunk_index": i,
            }
        )

    _save_store()
    logger.info(f"Stored {len(chunks)} chunks for document {doc_id}")


def search_similar(
    query_embedding: list[float],
    top_k: int = 5,
    min_threshold: float = 0.08,
) -> list[dict]:
    """Search for the most similar document chunks using cosine similarity."""
    store = _get_store()
    chunks = store.get("chunks", [])

    if not chunks:
        return []

    # Calculate similarity for each chunk
    scored = []
    for chunk in chunks:
        sim = _cosine_similarity(query_embedding, chunk["embedding"])
        if sim >= min_threshold:
            scored.append((sim, chunk))

    # Sort by similarity descending
    scored.sort(key=lambda x: x[0], reverse=True)

    # Return top_k results
    results = []
    for sim, chunk in scored[:top_k]:
        results.append(
            {
                "text": chunk["text"],
                "document_id": chunk["document_id"],
                "filename": chunk["filename"],
                "category": chunk["category"],
                "chunk_index": chunk["chunk_index"],
                "relevance_score": round(max(0.0, sim), 4),
            }
        )

    return results


def delete_document_chunks(doc_id: str) -> None:
    """Delete all chunks belonging to a document."""
    store = _get_store()
    original_count = len(store.get("chunks", []))
    store["chunks"] = [
        c for c in store.get("chunks", []) if c["document_id"] != doc_id
    ]
    deleted_count = original_count - len(store["chunks"])
    _save_store()
    if deleted_count > 0:
        logger.info(f"Deleted {deleted_count} chunks for document {doc_id}")


def get_collection_stats() -> dict:
    """Return basic stats about the vector store."""
    store = _get_store()
    return {
        "total_vectors": len(store.get("chunks", [])),
        "collection_name": "castcare_local_vectors",
    }
