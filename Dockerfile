# Production-Grade Python Runtime Dockerfile
# Python version tracks pyproject.toml requires-python (>=3.10).
FROM python:3.14-slim AS runtime

LABEL maintainer="ZHelm maintainers"
LABEL description="ZHelm wearable prop repository baseline container"

WORKDIR /app

# Copy necessary application modules, scripts, and tests
COPY scripts/ /app/scripts/
COPY tests/ /app/tests/
COPY README.md ABOUT.md /app/

# Create a secure non-root user and set permissions
RUN adduser -D -u 1000 appuser && \
    chown -R appuser:appuser /app

USER appuser

ENV PYTHONUNBUFFERED=1

# Default validation command (use `python` for Windows compatibility).
CMD ["python", "-m", "unittest", "discover", "-s", "tests", "-v"]
