# syntax=docker/dockerfile:1

# Build stage: Python 3.13 to match the distroless Debian 13 runtime below.
# If these minor versions differ, the copied packages won't import.
FROM python:3.13-slim-trixie AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --target=/build/site-packages -r requirements.txt

# Runtime stage: no shell, no package manager, runs as a non-root user.
FROM gcr.io/distroless/python3-debian13:nonroot
WORKDIR /app
COPY --from=builder /build/site-packages /app/site-packages
COPY app.py .
ENV PYTHONPATH=/app/site-packages \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
EXPOSE 8080
ENTRYPOINT ["/usr/bin/python3", "-m", "gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "app:app"]
