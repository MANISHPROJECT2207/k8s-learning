# Kubernetes Kind Cluster Setup

Basic Kubernetes project running on Kind (Kubernetes in Docker) cluster.

## Prerequisites

- Docker
- kubectl
- kind

Install kind:
```bash
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
```

## Quick Start

1. **Create the cluster:**
```bash
chmod +x setup.sh cleanup.sh
./setup.sh
```

2. **Access the application:**
```bash
# Access frontend (nginx)
curl -H "Host: app.local" http://localhost:8080

# Access backend API
curl -H "Host: app.local" http://localhost:8080/api

# Or use port-forward
kubectl port-forward -n demo-app svc/nginx-service 9090:80
curl http://localhost:9090
```

3. **Verify resources:**
```bash
kubectl get all -n demo-app
kubectl get ingress -n demo-app
```

## Project Structure

```
.
├── kind-config.yaml       # Kind cluster configuration
├── setup.sh              # Cluster setup script
├── cleanup.sh            # Cluster cleanup script
└── k8s/                  # Kubernetes manifests
    ├── namespace.yaml
    ├── configmap.yaml
    ├── secret.yaml
    ├── deployment.yaml
    ├── deployment-backend.yaml
    ├── service.yaml
    ├── service-backend.yaml
    └── ingress.yaml
```

## Components

- **Namespace**: demo-app
- **Deployments**: 
  - nginx-app (3 replicas) - Frontend
  - backend-api (2 replicas) - Backend API
- **Services**: 
  - nginx-service (port 80)
  - backend-service (port 5678)
- **Ingress**: NGINX ingress controller with routes:
  - `/` → nginx-service
  - `/api` → backend-service
- **ConfigMap**: Application configuration
- **Secret**: Sensitive data (base64 encoded)

## Useful Commands

```bash
# View pods
kubectl get pods -n demo-app

# View logs
kubectl logs -n demo-app -l app=nginx

# Scale deployment
kubectl scale deployment nginx-app -n demo-app --replicas=5

# Port forward (alternative to ingress)
kubectl port-forward -n demo-app svc/nginx-service 8080:80
kubectl port-forward -n demo-app svc/backend-service 8081:5678

# Delete cluster
./cleanup.sh
```

## Notes

- Secrets are base64 encoded (not encrypted)
- Default credentials in secret.yaml: `password123` and `my-secret-key`
- Frontend accessible at http://app.local
- Backend API accessible at http://app.local/api
