.PHONY: up down experiment-pod-delete experiment-network clean

KIND_CLUSTER ?= chaos-cluster
EXPERIMENT ?= pod-delete

up:
	@echo "Creating kind cluster $(KIND_CLUSTER)..."
	kind create cluster --name $(KIND_CLUSTER) --config kind-config.yaml 2>/dev/null || kind create cluster --name $(KIND_CLUSTER)
	@echo "Installing LitmusChaos..."
	kubectl apply -f https://litmuschaos.github.io/litmus/litmus-operator.yaml
	kubectl apply -f https://litmuschaos.github.io/litmus/litmus-admin-rbac.yaml
	@echo "Waiting for LitmusChaos pods to be ready..."
	kubectl wait --for=condition=ready pods --all -n litmus --timeout=120s
	@echo "Setup complete."

down:
	@echo "Deleting kind cluster $(KIND_CLUSTER)..."
	kind delete cluster --name $(KIND_CLUSTER)
	@echo "Tear-down complete."

experiment-pod-delete:
	@echo "Running pod-delete experiment..."
	kubectl apply -f workloads/
	@bash scripts/run-experiment.sh experiments/pod-delete.yaml

experiment-network:
	@echo "Running network latency experiment..."
	kubectl apply -f workloads/
	@bash scripts/run-experiment.sh experiments/network-latency.yaml

clean:
	@echo "Cleaning up..."
	-kind delete cluster --name $(KIND_CLUSTER)
	-docker system prune --volumes -f
	@echo "Clean complete."
