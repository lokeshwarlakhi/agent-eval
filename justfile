# Show all available commands when you just type `just`
default:
    @just --list

# Install all runtime and dev dependencies from uv.lock
sync:
    uv sync --all-groups

# Auto-fix and format code while developing (mutating)
fmt:
    uv run ruff check --fix .
    uv run ruff format .

# Verify lint and formatting without editing files (read-only, CI-safe)
lint:
    uv run ruff check .
    uv run ruff format --check .

# Run static type checking with ty
typecheck:
    uv run ty check

# Run the full test suite
test:
    uv run pytest -v

# Full read-only quality gate
check: lint typecheck test