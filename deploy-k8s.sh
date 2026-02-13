#!/bin/bash

# Kubernetes Kafka Deployment Script
echo "🚀 Deploying Kafka to Kubernetes..."

# Check if Kubernetes is running
if ! kubectl cluster-info &> /dev/null; then
    echo "❌ Kubernetes cluster is not accessible!"
    echo "Please enable Kubernetes in Docker Desktop:"
    echo "1. Open Docker Desktop"
    echo "2. Go to Settings > Kubernetes"
    echo "3. Check 'Enable Kubernetes'"
    echo "4. Click 'Apply & Restart'"
    exit 1
fi

echo "✅ Kubernetes cluster is running"

# Deploy components in order
echo "📦 Creating kafka-system namespace..."
kubectl apply -f k8s-namespace.yml

echo "🐘 Deploying Zookeeper..."
kubectl apply -f k8s-zookeeper.yml

echo "⏳ Waiting for Zookeeper to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/zookeeper -n kafka-system

echo "🔥 Deploying Kafka..."
kubectl apply -f k8s-kafka.yml

echo "⏳ Waiting for Kafka to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/kafka -n kafka-system

echo "🖥️ Deploying Kafka UI..."
kubectl apply -f k8s-kafka-ui.yml

echo "⏳ Waiting for Kafka UI to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/kafka-ui -n kafka-system

echo ""
echo "🎉 Kafka deployment completed!"
echo ""
echo "📋 Access Information:"
echo "├── Kafka UI: http://localhost:30080"
echo "├── Kafka Broker: localhost:30092"
echo "└── Namespace: kafka-system"
echo ""
echo "🔍 Useful commands:"
echo "├── Check pods: kubectl get pods -n kafka-system"
echo "├── Check services: kubectl get services -n kafka-system"
echo "├── View logs: kubectl logs -f deployment/kafka -n kafka-system"
echo "└── Delete deployment: kubectl delete namespace kafka-system"
echo ""