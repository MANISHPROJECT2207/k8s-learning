#!/bin/bash
set -e

export PATH=$HOME/bin:$PATH

echo "========================================="
echo "  Kubernetes Cluster Verification"
echo "========================================="
echo ""

echo "✓ Checking cluster..."
kind get clusters

echo ""
echo "✓ Checking nodes..."
kubectl get nodes

echo ""
echo "✓ Checking pods in demo-app namespace..."
kubectl get pods -n demo-app

echo ""
echo "✓ Checking services..."
kubectl get svc -n demo-app

echo ""
echo "✓ Checking ingress..."
kubectl get ingress -n demo-app

echo ""
echo "✓ Testing frontend service..."
kubectl port-forward -n demo-app svc/nginx-service 9090:80 > /dev/null 2>&1 &
PF_PID=$!
sleep 2
curl -s http://localhost:9090 | grep -q "Welcome to nginx" && echo "✅ Frontend is working!" || echo "❌ Frontend failed"
kill $PF_PID 2>/dev/null

echo ""
echo "✓ Testing backend service..."
kubectl port-forward -n demo-app svc/backend-service 9091:5678 > /dev/null 2>&1 &
PF_PID=$!
sleep 2
curl -s http://localhost:9091 | grep -q "Backend API Response" && echo "✅ Backend is working!" || echo "❌ Backend failed"
kill $PF_PID 2>/dev/null

echo ""
echo "========================================="
echo "  All checks complete!"
echo "========================================="
echo ""
echo "Access your services:"
echo "  Frontend: curl -H 'Host: app.local' http://localhost:8080"
echo "  Backend:  curl -H 'Host: app.local' http://localhost:8080/api"
