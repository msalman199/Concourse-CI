#!/bin/bash
echo "Starting deployment process..."

# Build Docker image
echo "Building Docker image..."
docker build -t sample-app:latest .

# Stop existing container if running
echo "Stopping existing container..."
docker stop sample-app-container 2>/dev/null || true
docker rm sample-app-container 2>/dev/null || true

# Run new container
echo "Starting new container..."
docker run -d --name sample-app-container -p 3000:3000 sample-app:latest

# Verify deployment
echo "Verifying deployment..."
sleep 5
curl -f http://localhost:3000/health || exit 1

echo "Deployment completed successfully!"
