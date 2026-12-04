"""Database access / business logic for TODO items."""

from datetime import datetime, timezone
from typing import Optional

from sqlalchemy.ext.asyncio import AsyncSession
from sqlmodel import select

from ..models import Todo


async def create_todo(session: AsyncSession, description: str) -> Todo:
    """Create a new TODO with a server-generated UUID and UNIX timestamp."""
    todo = Todo(
        description=description,
        created_at=int(datetime.now(timezone.utc).timestamp()),
    )
    session.add(todo)
    await session.commit()
    await session.refresh(todo)
    return todo


async def list_todos(session: AsyncSession) -> list[Todo]:
    """Return all existing TODO items."""
    result = await session.execute(select(Todo))
    return list(result.scalars().all())


async def mark_solved(session: AsyncSession, todo_id: str) -> Optional[Todo]:
    """Mark a TODO as completed. Returns None if the ID does not exist."""
    result = await session.execute(select(Todo).where(Todo.id == todo_id))
    todo = result.scalar_one_or_none()
    if todo is None:
        return None
    todo.completed = True
    session.add(todo)
    await session.commit()
    await session.refresh(todo)
    return todo


async def delete_todo(session: AsyncSession, todo_id: str) -> bool:
    """Delete a TODO by ID. Returns False if the ID does not exist."""
    result = await session.execute(select(Todo).where(Todo.id == todo_id))
    todo = result.scalar_one_or_none()
    if todo is None:
        return False
    await session.delete(todo)
    await session.commit()
    return True
