#!/bin/bash

echo "🚀 Starting Prometheus & Grafana Learning Environment"
echo "=================================================="

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "📦 Building and starting services..."
docker-compose up -d --build

echo "⏳ Waiting for services to be ready..."
sleep 10

echo "🔍 Checking service health..."

# Check Prometheus
if curl -s http://localhost:9090/-/healthy > /dev/null; then
    echo "✅ Prometheus is running at http://localhost:9090"
else
    echo "❌ Prometheus is not responding"
fi

# Check Grafana
if curl -s http://localhost:3000/api/health > /dev/null; then
    echo "✅ Grafana is running at http://localhost:3000"
else
    echo "❌ Grafana is not responding"
fi

# Check Sample App
if curl -s http://localhost:3001/health > /dev/null; then
    echo "✅ Sample App is running at http://localhost:3001"
else
    echo "❌ Sample App is not responding"
fi

echo ""
echo "🎯 Learning Resources:"
echo "====================="
echo "📊 Prometheus: http://localhost:9090"
echo "📈 Grafana: http://localhost:3000 (admin/admin)"
echo "🚀 Sample App: http://localhost:3001"
echo "📚 Documentation: ./docs/"
echo ""
echo "🔧 Useful Commands:"
echo "=================="
echo "View logs: docker-compose logs -f"
echo "Stop services: docker-compose down"
echo "Restart services: docker-compose restart"
echo ""
echo "📖 Start with the learning exercises in docs/learning-exercises.md"
echo "Happy learning! 🎉"
