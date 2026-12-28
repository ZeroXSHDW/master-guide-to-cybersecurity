FROM python:3.11-slim

WORKDIR /app

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash curl git && \
    rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . /app

# Make scripts executable
RUN chmod +x loop/*.sh tests/*.sh

# Default command
CMD ["bash", "loop/loop-runner.sh", "--once"]