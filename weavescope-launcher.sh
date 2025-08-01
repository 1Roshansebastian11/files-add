#!/bin/bash

# === Weave Scope One-Click Launcher ===

NAMESPACE="weave"

echo "🚀 Checking if Weave Scope is installed..."

# Check if Weave Scope is already installed
if ! kubectl get ns $NAMESPACE >/dev/null 2>&1; then
  echo "🔧 Deploying Weave Scope..."
  kubectl create namespace $NAMESPACE
  kubectl apply -n $NAMESPACE -f "https://cloud.weave.works/k8s/scope.yaml"
else
  echo "✅ Weave Scope namespace found. Skipping deployment."
fi

echo "⏳ Waiting for Weave Scope pods to be ready..."
kubectl wait --for=condition=Ready pod -l app=weave-scope -n $NAMESPACE --timeout=180s

echo "🌐 Starting port-forward on http://localhost:4040 ..."
kubectl port-forward -n $NAMESPACE service/weave-scope-app 4040:80 &
PF_PID=$!

# Give port-forward time to start
sleep 3

# Try to open in browser
if command -v xdg-open >/dev/null; then
  xdg-open http://localhost:4040
elif command -v gnome-open >/dev/null; then
  gnome-open http://localhost:4040
else
  echo "👉 Open your browser and go to: http://localhost:4040"
fi

# Keep port-forward alive until user stops
echo "🔄 Press [CTRL+C] to stop port-forward..."
wait $PF_PID
