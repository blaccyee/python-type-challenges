FROM python:3.12-slim

WORKDIR /app

# Install mypy and other dependencies
RUN pip install --no-cache-dir mypy

# Copy the source code
COPY . .

# Set the default command
CMD ["mypy", "--ignore-missing-imports", "--no-strict-optional", "--warn-unused-ignores", "basic/", "intermediate/"]
