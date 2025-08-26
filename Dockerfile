# Simple production-friendly Python base image
FROM python:3.12-slim

# Create and switch to the app directory
WORKDIR /app

# Install dependencies first (better layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY app.py .

# The app listens on 5000
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]
