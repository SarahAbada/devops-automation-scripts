#!/bin/bash

IMAGE_NAME="sample-app"
CONTAINER_NAME="sample-container"

echo "Checking Docker installation..."

if ! command -v docker &> /dev/null
then
    echo "Docker is not installed."
    exit 1
fi

echo "Docker found."

echo "Building Docker image..."
docker build -t $IMAGE_NAME .

if [ $? -ne 0 ]; then
    echo "Docker build failed."
    exit 1
fi

echo "Stopping existing container (if running)..."
docker stop $CONTAINER_NAME 2>/dev/null
docker rm $CONTAINER_NAME 2>/dev/null

echo "Running container..."
docker run -d --name $CONTAINER_NAME -p 3000:3000 $IMAGE_NAME

echo "Deployment complete."