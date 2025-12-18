# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements file
COPY requirement.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirement.txt

# Copy all Python files
COPY . .

# Create directory for outputs
RUN mkdir -p /app

# Set environment variables (API keys should be provided at runtime)
ENV PYTHONUNBUFFERED=1

# Run the summarizer script
# Note: URL should be provided via environment variable BLOG_URL or modify script to accept args
CMD ["python", "summarizer.py"]