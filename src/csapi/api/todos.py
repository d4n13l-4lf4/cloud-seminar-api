"""TODO CRUD endpoints: POST, GET, PUT, DELETE /todos."""

from fastapi import APIRouter, Depends, HTTPException, status
from pydantic import BaseModel
from sqlalchemy.ext.asyncio import AsyncSession

from ..services.todo_service import create_todo, delete_todo, list_todos, mark_solved
from ..database import get_session
from ..models import Todo

router = APIRouter()


class TodoCreate(BaseModel):
    """Request body for creating a TODO: {"description": "string"}."""

    description: str


class TodoUpdate(BaseModel):
    """Request body for marking a TODO as solved: {"completed": true}."""

    completed: bool


@router.post(
    "/todos",
    response_model=Todo,
    status_code=status.HTTP_201_CREATED,
)
async def create_todo_endpoint(
    todo_in: TodoCreate, session: AsyncSession = Depends(get_session)
) -> Todo:
    """Create a new TODO from a description."""
    return await create_todo(session, todo_in.description)


@router.get("/todos", response_model=list[Todo])
async def list_todos_endpoint(
    session: AsyncSession = Depends(get_session),
) -> list[Todo]:
    """List all existing TODO items."""
    return await list_todos(session)


@router.put("/todos/{todo_id}", response_model=Todo)
async def mark_solved_endpoint(
    todo_id: str,
    todo_in: TodoUpdate,
    session: AsyncSession = Depends(get_session),
) -> Todo:
    """Mark a TODO as completed. Returns 404 if the ID does not exist."""
    todo = await mark_solved(session, todo_id)
    if todo is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, detail="Todo not found"
        )
    return todo


@router.delete("/todos/{todo_id}", status_code=status.HTTP_204_NO_CONTENT)
async def delete_todo_endpoint(
    todo_id: str,
    session: AsyncSession = Depends(get_session),
) -> None:
    """Delete a TODO by ID. Returns 204 on success, 404 if not found."""
    deleted = await delete_todo(session, todo_id)
    if not deleted:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, detail="Todo not found"
        )
    return None
