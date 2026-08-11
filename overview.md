# Project Overview: CastCare

**CastCare** is a full-stack application designed for "Digital machine inventory & 3D twin for casting & industrial machinery." It appears to be an intelligent system that helps manage industrial machines and provides an AI-powered knowledge base for querying documents and technical manuals.

## 1. Architecture

The project is divided into a frontend (Flutter) and a backend (Python/FastAPI), utilizing a SQLite database (with async support) and a local Vector Database (ChromaDB) for AI functionality.

### 1.1 Frontend (`/frontend/foundry_floor`)
- **Framework**: Flutter (Dart) targeting cross-platform (currently configured with web and windows builds).
- **State Management**: Riverpod (`flutter_riverpod`, `riverpod_annotation`).
- **Routing**: `go_router`.
- **Networking**: `dio`.
- **Code Generation**: `freezed`, `json_serializable`.
- **Key Features**:
  - Material Design UI with Google Fonts.
  - Image picking and file selection (`image_picker`, `file_picker`), suggesting users can upload machine images and technical documents.
  - Deployment configurations for Vercel (`vercel.json`) and Firebase (`firebase.json`).

### 1.2 Backend (`/backend`)
- **Framework**: FastAPI (Python) running on Uvicorn.
- **Database**: 
  - Relational: SQLite via `aiosqlite` with `sqlalchemy` for ORM, managed by `alembic` for migrations.
  - Vector DB: `chromadb` (ChromaDB) for storing and querying embeddings.
- **AI & Knowledge Base**:
  - Uses `google-genai` for Large Language Model (LLM) capabilities.
  - Supports parsing multiple file formats: PDFs (`PyPDF2`), Word documents (`python-docx`), Excel (`openpyxl`), PowerPoint (`python-pptx`), and Images (`Pillow`). This indicates a strong Retrieval-Augmented Generation (RAG) feature where users can chat with machine manuals or logs.
- **Project Structure**:
  - Follows standard FastAPI architecture: `routers/` (API endpoints), `schemas/` (Pydantic validation), `services/` (business logic), `models/` (database models).
  - Contains a `chroma_data/` directory for persistent vector storage, and an `uploads/` directory for temporary/persistent file uploads.

## 2. Infrastructure & Tooling
- **Containerization**: `Dockerfile` present in the backend for easy deployment.
- **Deployment**: `render.yaml` present in the backend, suggesting deployment to Render.com.
- **Other files**: 
  - A root `test-openrouter.js` script, likely used to experiment with OpenRouter LLM APIs.
  - A massive `project_info.txt` file (approx. 29 MB) at the root, which might be a raw data dump or dataset used for training/seeding the knowledge base.

## 3. Summary for AI Models
If you are an AI model reading this, understand that this is an industrial tech stack implementing a complete RAG (Retrieval-Augmented Generation) pipeline for machine maintenance and inventory. The Flutter frontend communicates with the FastAPI backend, which in turn manages relational data (machines, users) in SQLite and semantic document data in ChromaDB, utilizing Google GenAI for answering technical queries based on uploaded manuals and documents.
