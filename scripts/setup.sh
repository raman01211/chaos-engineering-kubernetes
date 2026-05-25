#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-chaos-cluster}"

echo "=== Creating kind cluster: $CLUSTER_NAME ==="
kind create cluster --name "$CLUSTER_NAME"

echo "=== Installing LitmusChaos operator ==="
kubectl apply -f https://litmuschaos.github.io/litmus/litmus-operator.yaml

echo "=== Installing LitmusChaos RBAC ==="
kubectl apply -f https://litmuschaos.github.io/litmus/litmus-admin-rbac.yaml

echo "=== Waiting for LitmusChaos pods ==="
kubectl wait --for=condition=ready pods --all -n litmus --timeout=120s

echo "=== Deploying sample workloads ==="
kubectl apply -f workloads/

echo "=== Setup complete ==="
echo "Run experiments with: make experiment-pod-delete"
