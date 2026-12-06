# Show all available commands when you just type `just`
default:
    @just --list

# Install all runtime and dev dependencies from uv.lock
sync:
    uv sync --all-groups

# Auto-fix lint issues and format code with Ruff
lint:
    uv run ruff check --fix .
    uv run ruff format .

# Run static type checking with ty
typecheck:
    uv run ty check

# Run the full test suite
test:
    uv run pytest -v

# Run the entire local quality gate in one shot
check: lint typecheck test