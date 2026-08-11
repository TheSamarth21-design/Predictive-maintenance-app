"""Application configuration loaded from environment variables."""

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Central configuration for the CastCare API."""

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

    # Database
    DATABASE_URL: str = (
        "postgresql+asyncpg://postgres:postgres@localhost:5432/foundryfloor"
    )

    # CORS
    CORS_ORIGINS: str = "*"

    # App metadata
    APP_TITLE: str = "CastCare API"
    APP_VERSION: str = "0.1.0"
    DEBUG: bool = False

    # AI Knowledge Base
    GEMINI_API_KEY: str = ""
    UPLOAD_DIR: str = "./uploads"
    CHROMA_DIR: str = "./chroma_data"

    # Server
    PORT: int = 8000

    @property
    def cors_origins_list(self) -> list[str]:
        return [origin.strip() for origin in self.CORS_ORIGINS.split(",")]


settings = Settings()
