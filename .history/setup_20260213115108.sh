#!/bin/bash

# Kafka + Kubernetes Setup Script
echo "🚀 Starting Kafka with Kubernetes setup..."

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command_exists docker; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command_exists kubectl; then
    echo "❌ kubectl is not installed. Please install kubectl first."
    exit 1
fi

# Check if Docker Desktop Kubernetes is enabled
if ! kubectl cluster-info >/dev/null 2>&1; then
    echo "❌ Kubernetes cluster not accessible. Please enable Kubernetes in Docker Desktop."
    echo "   Go to Docker Desktop -> Settings -> Kubernetes -> Enable Kubernetes"
    exit 1
fi

echo "✅ All prerequisites met!"

# Option 1: Docker Compose (simpler)
echo
echo "Choose your setup option:"
echo "1) Docker Compose (easier, good for learning)"
echo "2) Kubernetes (more realistic production setup)"
read -p "Enter your choice (1 or 2): " choice

case $choice in
    1)
        echo "🐳 Starting with Docker Compose..."
        docker-compose up -d
        echo "✅ Kafka is starting up!"
        echo "📊 Kafka UI will be available at: http://localhost:8080"
        echo "🔌 Kafka broker available at: localhost:9092"
        ;;
    2)
        echo "☸️ Starting with Kubernetes..."
        
        # Apply Kubernetes configurations
        kubectl apply -f k8s-namespace.yml
        echo "✅ Namespace created"
        
        kubectl apply -f k8s-zookeeper.yml
        echo "✅ Zookeeper deployed"
        
        kubectl apply -f k8s-kafka.yml
        echo "✅ Kafka deployed"
        
        kubectl apply -f k8s-kafka-ui.yml
        echo "✅ Kafka UI deployed"
        
        echo "⏳ Waiting for pods to be ready..."
        kubectl wait --for=condition=ready pod -l app=zookeeper -n kafka-system --timeout=60s
        kubectl wait --for=condition=ready pod -l app=kafka -n kafka-system --timeout=120s
        kubectl wait --for=condition=ready pod -l app=kafka-ui -n kafka-system --timeout=60s
        
        echo "✅ All services are ready!"
        echo "📊 Kafka UI available at: http://localhost:30080"
        echo "🔌 Kafka broker available at: localhost:30092"
        ;;
    *)
        echo "❌ Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo
echo "🎉 Setup complete!"
echo
echo "📚 Quick Start Guide:"
echo "1. Access Kafka UI in your browser using the URL above"
echo "2. Create a topic called 'test-topic'"
echo "3. Send some test messages"
echo "4. Watch them appear in real-time!"
echo
echo "🛑 To stop everything:"
if [ "$choice" = "1" ]; then
    echo "   docker-compose down"
else
    echo "   kubectl delete namespace kafka-system"
fi