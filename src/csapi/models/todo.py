"""TODO item data model."""

import uuid
from sqlmodel import SQLModel, Field


class Todo(SQLModel, table=True):
    """Represents a single task a user wants to track."""

    id: str = Field(default_factory=lambda: str(uuid.uuid4()), primary_key=True)
    description: str
    created_at: int  # UNIX timestamp, set at creation
    completed: bool = False  # defaults to incomplete
