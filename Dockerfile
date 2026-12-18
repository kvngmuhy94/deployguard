
# Use a lightweight Python base image
FROM python:3.12-slim

RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
LABEL org.opencontainers.image.source="https://github.com/kvngmuhy94/deployguard"

# Set the working directory
WORKDIR /app

# Configure Python environment variables
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV PORT=8080

# Copy application source code
COPY --chown=10001:10001 app/ ./app/

# Run the application as a non-root user
USER 10001:10001

# Document the application port
EXPOSE 8080

# Configure container health monitoring
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/healthz', timeout=3)"

# Start the application
CMD ["python", "-m", "app.server"]
