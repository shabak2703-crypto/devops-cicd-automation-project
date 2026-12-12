
# Step 1: Use Python base image
FROM python:3.12-slim

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy requirements file
COPY app/requirements.txt .

# Step 4: Install dependencies
RUN apt-get update && \
    apt-get install -y docker.io curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Step 5: Copy application code
COPY app/ ./app/

# Step 6: Expose application port
EXPOSE 5000

# Step 7: Start application
CMD ["python", "app/app.py"]
 