<div align="center">

# Chaos Engineering for Kubernetes

[![LitmusChaos](https://img.shields.io/badge/LitmusChaos-2.x-blueviolet?logo=litmuschaos)](https://litmuschaos.io)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-1.27+-326CE5?logo=kubernetes)](https://kubernetes.io)
[![Kind](https://img.shields.io/badge/local-Kind-green?logo=kubernetes)](https://kind.sigs.k8s.io)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/raman01211/chaos-engineering-kubernetes/pulls)
[![Run Locally](https://img.shields.io/badge/Run%20Locally-%E2%9A%A1-blue?style=for-the-badge)](.#quick-start)

Systematic chaos engineering experiments using LitmusChaos to validate resilience of Kubernetes workloads on AKS and EKS.

</div>

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/#installation) (`brew install kind` on macOS)
- [kubectl](https://kubernetes.io/docs/tasks/tools/#kubectl) (`brew install kubectl` on macOS)

## Quick Start

```bash
# 1. Start local kind cluster + install LitmusChaos
make up

# 2. Run a pod-delete experiment
make experiment-pod-delete

# 3. Tear down
make down
```

## Experiment Types

| Category | Experiments |
|----------|------------|
| Pod Chaos | pod-delete, pod-cpu-hog, pod-memory-hog, container-kill |
| Network Chaos | network-latency, packet-loss, network-partition |
| Node Chaos | node-drain, node-cpu-hog, node-poweroff |
| DNS Chaos | dns-error, dns-latency |
| HTTP Chaos | http-status-code, http-timeout, request-abort |

## Tech Stack

| Category | Technology |
|----------|-----------|
| Chaos Engine | LitmusChaos |
| Kubernetes | AKS, EKS, GKE |
| Monitoring | Prometheus, Grafana |
| GitOps | ArgoCD |
| Infrastructure | Terraform, Helm |

## Getting Started

```bash
kubectl apply -f https://litmuschaos.github.io/litmus/litmus-operator.yaml
kubectl get pods -n litmus
kubectl apply -f experiments/pod-delete.yaml
```

## Example Experiment

```yaml
apiVersion: litmuschaos.io/v1alpha1
kind: ChaosEngine
spec:
  engineState: 'active'
  appinfo:
    appns: 'default'
    applabel: 'app=nginx'
  chaosServiceAccount: nginx-sa
  experiments:
  - name: pod-delete
    spec:
      components:
        env:
        - name: TOTAL_CHAOS_DURATION
          value: '30'
        - name: FORCE
          value: 'true'
```

---

*More at [ramansrivastava.dev](https://ramansrivastava.dev) | [github.com/raman01211](https://github.com/raman01211)*
