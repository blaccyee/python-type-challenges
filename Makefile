.PHONY: help typing typing-local clean

# Default target
help:
	@echo "Available commands:"
	@echo "  make typing      - Run type checking in Docker container"
	@echo "  make typing-local - Run type checking locally (requires mypy)"
	@echo "  make clean       - Remove Docker containers and images"
	@echo "  make help        - Show this help message"

# Run type checking in Docker container
typing:
	@echo "Running type checking in Docker container..."
	docker build -t python-type-challenges .
	docker run --rm python-type-challenges

# Run type checking locally (requires mypy to be installed)
typing-local:
	@echo "Running type checking locally..."
	@if command -v mypy >/dev/null 2>&1; then \
		mypy --ignore-missing-imports --no-strict-optional --warn-unused-ignores basic/ intermediate/; \
	else \
		echo "mypy not found. Please install it with: pip install mypy"; \
		echo "Or use: make typing (runs in Docker)"; \
		exit 1; \
	fi

# Clean up Docker resources
clean:
	@echo "Cleaning up Docker resources..."
	docker rmi python-type-challenges 2>/dev/null || true
