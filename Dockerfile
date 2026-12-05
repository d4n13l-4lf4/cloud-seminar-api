# Use Debian Bookworm slim with Python 3.12 as the build stage
FROM python:3.12-slim-bookworm AS builder
# Copy the uv and uvx binaries from the official uv image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set the working directory inside the builder stage
WORKDIR /app
# Copy files instead of hardlinking across filesystems and precompile bytecode
ENV UV_LINK_MODE=copy UV_COMPILE_BYTECODE=1

# Copy dependency specification and lockfile first for layer caching
COPY pyproject.toml uv.lock README.md ./
# Install locked production dependencies without installing the local project yet
RUN uv sync --frozen --no-dev --no-install-project

# Copy the application source tree into the builder image
COPY src ./src
# Install the cspi project package into the virtual environment
RUN uv sync --frozen --no-dev

# Start a clean runtime stage from the same Python slim base image
FROM python:3.12-slim-bookworm AS runtime
# Set the working directory inside the runtime container
WORKDIR /app
# Prepend the virtual environment bin directory to PATH
ENV PATH="/app/.venv/bin:$PATH"

# Copy only the built virtual environment from the builder stage
COPY --from=builder /app/.venv /app/.venv
# Copy only the cspi package source code from the builder stage
COPY --from=builder /app/src ./src

# Document the default container port
ENV PORT=8089
EXPOSE 8089

# Start Uvicorn using the configured port
CMD ["sh", "-c", "uvicorn csapi.main:app --host 0.0.0.0 --port ${PORT}"]