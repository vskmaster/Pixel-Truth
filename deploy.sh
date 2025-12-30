#!/bin/bash
set -e

echo "🚀 PixelTruth Deployment Script"
echo "=================================="

# Build frontend
echo "📦 Building frontend..."
cd frontend
npm ci
npm run build
cd ..

# Build backend Docker image
echo "🐳 Building Docker images..."
docker-compose build

# Start services
echo "▶️  Starting services..."
docker-compose up -d

# Wait for services to be ready
echo "⏳ Waiting for services to be ready..."
sleep 5

# Health check
echo "🏥 Checking API health..."
if curl -f http://localhost:5000/health; then
    echo "✅ API is healthy"
else
    echo "❌ API health check failed"
    docker-compose down
    exit 1
fi

echo ""
echo "✅ PixelTruth is running!"
echo ""
echo "URLs:"
echo "  Frontend: http://localhost:3000"
echo "  API: http://localhost:5000"
echo ""
echo "To stop: docker-compose down"
