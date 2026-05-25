# Chaos Engineering for Kubernetes

Systematic chaos engineering experiments using LitmusChaos to validate resilience of Kubernetes workloads on AKS and EKS.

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
