#!/bin/bash
set -e

echo "Deleting Kind cluster..."
kind delete cluster --name dev-cluster

echo "Cluster deleted successfully!"
