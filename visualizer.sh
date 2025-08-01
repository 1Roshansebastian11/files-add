#!/bin/bash

# Visualizer setup script for Kubernetes (Minikube + KubeView)

set -e  # Exit on error

echo "🚀 Starting Kubernetes Visualizer Setup..."

# Step 1: Start Minikube if not running
if ! minikube status &>/dev/null; then
  echo "🔹 Minikube is not running. Starting Minikube..."
  minikube start
else
  echo "✅ Minikube is already running."
fi

# Step 2: Add Helm repo for KubeView if not added
if ! helm repo list | grep -q "kv2"; then
  echo "🔹 Adding KubeView Helm repository..."
  helm repo add kv2 https://benc-uk.github.io/kubeview/charts
  helm repo update
else
  echo "✅ Helm repo kv2 already exists."
fi

# Step 3: Install KubeView
echo "🔹 Installing KubeView..."
helm install kubeview kv2/kubeview --namespace kubeview --create-namespace || {
  echo "⚠️ KubeView already installed, upgrading..."
  helm upgrade kubeview kv2/kubeview --namespace kubeview
}

# Step 4: Expose the KubeView service
echo "🔹 Exposing KubeView service..."
minikube service kubeview -n kubeview --url

echo "🎉 KubeView Visualizer is ready!"
echo "Open the above URL in your browser."
