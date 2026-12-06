"""Async database setup: SQLAlchemy engine + session factory for PostgreSQL."""

import os
from typing import AsyncGenerator

from sqlalchemy.ext.asyncio import (
    AsyncSession,
    create_async_engine,
    async_sessionmaker,
)
from sqlmodel import SQLModel


def get_database_uri() -> str:
    """Return an async-capable PostgreSQL URI from the env var.

    Accepts both ``postgresql://`` and ``postgresql+asyncpg://`` schemes and
    normalizes to the asyncpg driver required by the async engine.
    """
    uri = os.environ["DATABASE_CONNECTION_STRING"]
    if uri.startswith("postgresql://"):
        uri = uri.replace("postgresql://", "postgresql+asyncpg://", 1)
    return uri


engine = create_async_engine(get_database_uri(), echo=False)
async_session = async_sessionmaker(
    engine, expire_on_commit=False, class_=AsyncSession
)


async def init_db() -> None:
    """Create all SQLmodel tables on startup."""
    async with engine.begin() as conn:
        await conn.run_sync(SQLModel.metadata.create_all)


async def get_session() -> AsyncGenerator[AsyncSession, None]:
    """FastAPI dependency that yields an async DB session."""
    async with async_session() as session:
        yield session
