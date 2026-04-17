#!/bin/bash

echo "Checking dependencies..."

if ! command -v docker &> /dev/null; then
    echo "Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker compose &> /dev/null; then
    echo "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "Docker and Docker Compose are installed."

echo "Building Docker images..."
docker compose build

echo "Starting services..."
docker compose up -d

echo "Waiting for services to be ready..."
sleep 5

echo "Container status:"
docker compose ps

echo ""
echo "App is ready!"
echo "Frontend:       http://localhost:3000"
echo "Vote Service:   http://localhost:8000"
echo "Result Service: http://localhost:5000"
