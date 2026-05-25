#!/usr/bin/env bash
set -euo pipefail

EXPERIMENT_FILE="${1:-experiments/pod-delete.yaml}"

if [ ! -f "$EXPERIMENT_FILE" ]; then
  echo "Error: Experiment file '$EXPERIMENT_FILE' not found."
  exit 1
fi

echo "=== Applying experiment: $EXPERIMENT_FILE ==="
kubectl apply -f "$EXPERIMENT_FILE"

ENGINE_NAME=$(grep -A2 'kind: ChaosEngine' "$EXPERIMENT_FILE" | grep 'name:' | awk '{print $2}')
NAMESPACE=$(grep -A3 'kind: ChaosEngine' "$EXPERIMENT_FILE" | grep 'namespace:' | awk '{print $2}')
NAMESPACE="${NAMESPACE:-default}"

echo "=== Waiting for experiment '$ENGINE_NAME' to complete ==="
kubectl wait --for=condition=Complete chaosengine/"$ENGINE_NAME" -n "$NAMESPACE" --timeout=180s 2>/dev/null || \
  kubectl wait --for=condition=Running chaosengine/"$ENGINE_NAME" -n "$NAMESPACE" --timeout=180s 2>/dev/null || true

echo "=== Experiment status ==="
kubectl get chaosresult -n "$NAMESPACE" -o wide 2>/dev/null || echo "No ChaosResult found."

echo "=== Experiment output ==="
kubectl describe chaosengine "$ENGINE_NAME" -n "$NAMESPACE" 2>/dev/null | tail -20
