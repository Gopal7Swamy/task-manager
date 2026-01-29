#!/bin/bash

# Task Manager - Build and Run Script with Podman

echo "🚀 Starting Task Manager with Podman..."

# Check if Podman is installed
if ! command -v podman &> /dev/null; then
    echo "❌ Podman is not installed."
    echo "Please install Podman: https://podman.io/getting-started/installation"
    exit 1
fi

# Check if Podman Compose is installed
if ! command -v podman-compose &> /dev/null; then
    echo "❌ Podman Compose is not installed."
    echo "Install with: pip3 install podman-compose"
    echo "Or on macOS: brew install podman-compose"
    exit 1
fi

echo "✅ Using Podman Compose"

# Check if Podman machine is running (for macOS/Windows)
if ! podman info > /dev/null 2>&1; then
    echo "⚠️  Podman machine is not running. Starting..."
    podman machine start 2>/dev/null || {
        echo "❌ Failed to start Podman machine."
        echo "Initialize with: podman machine init && podman machine start"
        exit 1
    }
fi

# Check if .env.docker exists
if [ ! -f ../.env.docker ]; then
    echo "⚠️  .env.docker not found. Creating from template..."
    cp ../.env.docker.example ../.env.docker
fi

# Stop and remove existing containers
echo "🧹 Cleaning up existing containers..."
podman-compose -f ../docker-compose.yml down

# Build and start services
echo "🏗️  Building and starting services..."
podman-compose -f ../docker-compose.yml up --build -d

# Wait for services to be healthy
echo "⏳ Waiting for services to be ready..."
sleep 10

# Check service status
echo ""
echo "📊 Service Status:"
podman-compose -f ../docker-compose.yml ps

echo ""
echo "✅ Task Manager is running!"
echo ""
echo "🌐 Frontend: http://localhost:3000"
echo "🔧 Backend API: http://localhost:5000"
echo "🗄️  MongoDB: mongodb://localhost:27017/taskmanager"
echo ""
echo "📝 View logs: podman-compose -f docker-compose.yml logs -f"
echo "🛑 Stop all: podman-compose -f docker-compose.yml down"
