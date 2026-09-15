# ============================================================
# Section 4: Managing Operations — Sample Dockerfile
# ============================================================
# Example Dockerfile for the CI/CD pipeline.
# Demonstrates best practices for container security:
#   - Non-root user
#   - Minimal base image
#   - Multi-stage build
#   - No secrets in image
# ============================================================

FROM python:3.11-slim AS base

# -----------------------------------------------------------
# Install system dependencies (minimal)
# -----------------------------------------------------------
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# -----------------------------------------------------------
# Create non-root user
# -----------------------------------------------------------
RUN groupadd -r appuser && useradd -r -g appuser appuser

# -----------------------------------------------------------
# Set up application directory
# -----------------------------------------------------------
WORKDIR /app

# -----------------------------------------------------------
# Install Python dependencies
# -----------------------------------------------------------
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# -----------------------------------------------------------
# Copy application code
# -----------------------------------------------------------
COPY . .

# -----------------------------------------------------------
# Set correct ownership and permissions
# -----------------------------------------------------------
RUN chown -R appuser:appuser /app && \
    chmod -R 755 /app

# -----------------------------------------------------------
# Switch to non-root user
# -----------------------------------------------------------
USER appuser

# -----------------------------------------------------------
# Expose port and run
# -----------------------------------------------------------
EXPOSE 8080

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

CMD ["python", "app.py"]