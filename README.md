# 🚀 Kafka on Kubernetes with Docker

A complete Apache Kafka streaming platform deployed on Kubernetes using Docker Desktop, featuring Zookeeper coordination, Kafka UI management interface, and automated deployment scripts.

# 🚀 Kafka UI
![alt text](Kafka_UI_1.png) 

![alt text](Kafka_UI_2.png) 

![alt text](Kafka_UI_3.png)

![alt text](Kafka_UI_4.png) 

## 📋 Project Overview

This project demonstrates a production-ready Kafka cluster deployment on Kubernetes, providing a robust foundation for real-time data streaming applications. The setup includes all necessary components for a fully functional Kafka ecosystem with visual management capabilities.

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────┐
│                 kafka-system namespace                  │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │  Zookeeper   │  │    Kafka     │  │   Kafka UI   │  │
│  │  Port: 2181  │  │  Port: 9092  │  │  Port: 8080  │  │
│  │              │  │              │  │              │  │
│  │ Coordination │  │ Message      │  │ Web          │  │
│  │ Service      │  │ Broker       │  │ Interface    │  │
│  └──────────────┘  └──────────────┘  └──────────────┘  │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## ✨ Features

- **🐳 Containerized Deployment**: Full Docker containerization with Kubernetes orchestration
- **🔧 Auto-Configuration**: Automated setup scripts for quick deployment
- **🌐 Web UI**: Kafka UI for visual cluster management and monitoring
- **📊 Resource Management**: Configured resource limits and requests for optimal performance
- **🔄 High Availability**: Scalable architecture ready for production environments
- **📈 Monitoring Ready**: Built-in logging and metrics capabilities

## 🛠️ Tech Stack

| Component | Technology | Version | Purpose |
|-----------|------------|---------|---------|
| **Orchestration** | Kubernetes | Latest | Container orchestration |
| **Container Runtime** | Docker Desktop | Latest | Local development environment |
| **Message Broker** | Apache Kafka | 7.4.0 | Distributed streaming platform |
| **Coordination** | Apache Zookeeper | Latest | Cluster coordination |
| **Management UI** | Kafka UI | Latest | Web-based cluster management |

## 📁 Project Structure

```
├── deploy-k8s.sh          # Automated Kubernetes deployment script
├── docker-compose.yml     # Docker Compose configuration (alternative)
├── k8s-kafka-ui.yml       # Kafka UI Kubernetes manifests
├── k8s-kafka.yml          # Kafka broker Kubernetes manifests
├── k8s-namespace.yml      # Namespace definition
├── k8s-zookeeper.yml      # Zookeeper Kubernetes manifests
├── setup.sh               # General setup script
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites

- **Docker Desktop** installed and running
- **Kubernetes** enabled in Docker Desktop
- **kubectl** CLI tool installed

### 1. Enable Kubernetes in Docker Desktop

1. Open Docker Desktop
2. Go to Settings → Kubernetes
3. Check "Enable Kubernetes"
4. Click "Apply & Restart"

### 2. Deploy Kafka Cluster

```bash
# Clone the repository
git clone <your-repo-url>
cd kafka-kubernetes-docker

# Make deployment script executable
chmod +x deploy-k8s.sh

# Deploy to Kubernetes
./deploy-k8s.sh
```

### 3. Verify Deployment

```bash
# Check pod status
kubectl get pods -n kafka-system

# Check services
kubectl get services -n kafka-system

# View logs
kubectl logs -f deployment/kafka -n kafka-system
```

## 🎯 Access Points

| Service | URL | Purpose |
|---------|-----|---------|
| **Kafka UI** | http://localhost:30080 | Visual cluster management |
| **Kafka Broker** | localhost:30092 | Application connections |
| **Zookeeper** | localhost:2181 | Coordination service |

## 🔧 Usage Examples

### Create a Topic

```bash
kubectl exec -n kafka-system deployment/kafka -- \
  kafka-topics --bootstrap-server localhost:9092 \
  --create --topic my-topic \
  --partitions 3 --replication-factor 1
```

### Send Messages

```bash
echo "Hello Kafka!" | kubectl exec -n kafka-system deployment/kafka -i -- \
  kafka-console-producer --bootstrap-server localhost:9092 --topic my-topic
```

### Consume Messages

```bash
kubectl exec -n kafka-system deployment/kafka -- \
  kafka-console-consumer --bootstrap-server localhost:9092 \
  --topic my-topic --from-beginning
```

### List All Topics

```bash
kubectl exec -n kafka-system deployment/kafka -- \
  kafka-topics --bootstrap-server localhost:9092 --list
```

## 📊 Monitoring & Management

### Kubernetes Commands

```bash
# Monitor pods in real-time
kubectl get pods -n kafka-system -w

# Check resource usage
kubectl top pods -n kafka-system

# View detailed pod information
kubectl describe pod <pod-name> -n kafka-system

# Scale deployments
kubectl scale deployment kafka --replicas=3 -n kafka-system
```

### Log Management

```bash
# Follow Kafka logs
kubectl logs -f deployment/kafka -n kafka-system

# Follow Zookeeper logs
kubectl logs -f deployment/zookeeper -n kafka-system

# Follow Kafka UI logs
kubectl logs -f deployment/kafka-ui -n kafka-system
```

## 🔄 Alternative: Docker Compose

For simpler local development, you can also use Docker Compose:

```bash
# Start with Docker Compose
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f
```

## 🧹 Cleanup

### Remove Kubernetes Deployment

```bash
# Delete the entire namespace (removes all resources)
kubectl delete namespace kafka-system
```

### Remove Docker Compose

```bash
# Stop and remove containers
docker-compose down --volumes
```

## ⚙️ Configuration

### Resource Limits

The deployment includes configured resource limits:

- **Kafka**: 1GB RAM, 1 CPU (max) | 512MB RAM, 500m CPU (request)
- **Zookeeper**: 512MB RAM, 500m CPU (max) | 256MB RAM, 250m CPU (request)
- **Kafka UI**: 512MB RAM, 500m CPU (max) | 256MB RAM, 250m CPU (request)

### Environment Variables

Key environment variables are configured for optimal performance:
- Kafka auto-topic creation enabled
- 168-hour log retention
- Single replica factor for development

## 🐛 Troubleshooting

### Common Issues

**Pods not starting:**
```bash
kubectl describe pods -n kafka-system
kubectl logs <pod-name> -n kafka-system
```

**Port conflicts:**
```bash
# Check what's running on ports
lsof -i :30080  # Kafka UI
lsof -i :30092  # Kafka
```

**Kubernetes not enabled:**
- Ensure Kubernetes is enabled in Docker Desktop
- Restart Docker Desktop if needed

## 🚀 Production Considerations

For production deployment, consider:

- **Persistent Storage**: Add PersistentVolumes for data persistence
- **Multiple Brokers**: Scale Kafka brokers for high availability
- **Security**: Configure SSL/TLS and authentication
- **Monitoring**: Add Prometheus and Grafana
- **Backup Strategy**: Implement data backup procedures

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙋‍♂️ Author
**Roshan**


## ⭐ Acknowledgments

- Apache Kafka community for the excellent documentation
- Confluent for providing reliable Docker images
- Provectus for the intuitive Kafka UI interface

---

*Built with ❤️ using Kubernetes, Docker, and Apache Kafka*