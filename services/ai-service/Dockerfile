FROM python:3.12-slim

WORKDIR /app

# Install system dependencies and networking tools
RUN apt-get update && apt-get install -y \
    libpq-dev \
    curl \
    gcc \
    iputils-ping \
    dnsutils \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first
COPY requirements.txt .

# Install with retries
RUN pip install --no-cache-dir --default-timeout=100 -r requirements.txt || \
    pip install --no-cache-dir --default-timeout=100 -r requirements.txt

# Copy the rest of the application
COPY . .

# Create .env with correct service names
RUN echo "DATABASE_URL=postgresql://postgres:postgres@aionex-postgres:5432/aionex" > .env && \
    echo "REDIS_HOST=aionex-redis" >> .env && \
    echo "REDIS_PORT=6379" >> .env && \
    echo "MINIO_ENDPOINT=aionex-minio" >> .env && \
    echo "MINIO_PORT=9000" >> .env && \
    echo "MINIO_ACCESS_KEY=admin" >> .env && \
    echo "MINIO_SECRET_KEY=StrongPassword123" >> .env && \
    echo "MINIO_SECURE=false" >> .env && \
    echo "PORT=5000" >> .env && \
    echo "ENVIRONMENT=development" >> .env && \
    echo "DEBUG=true" >> .env && \
    echo "LOG_LEVEL=INFO" >> .env

# Expose port
EXPOSE 5000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:5000/api/v1/health || exit 1

# Start the application
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "5000"]
