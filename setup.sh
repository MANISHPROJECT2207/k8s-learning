#!/bin/bash
set -e

export PATH=$HOME/bin:$PATH

echo "Creating Kind cluster..."
kind create cluster --config kind-config.yaml --name dev-cluster

echo "Installing NGINX Ingress Controller..."
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

echo "Waiting for ingress controller to be ready..."
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=90s

echo "Applying Kubernetes resources..."
kubectl apply -f k8s/

echo "Cluster setup complete!"
echo "Run 'kubectl get all -n default' to see your resources"
