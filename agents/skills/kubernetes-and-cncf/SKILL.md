---
name: kubernetes-and-cncf
description: Standardize Kubernetes manifests, Helm charts, Kustomize overlays, and CNCF platform components with production reliability and security defaults.
---

# Kubernetes & CNCF Platform Standards

* **Resource Contracts:** Always define `resources.requests` (CPU and memory) and `resources.limits.memory`. Avoid CPU limits unless throttling is explicitly desired.
* **Pod Security:** Enforce `runAsNonRoot: true`, `allowPrivilegeEscalation: false`, `readOnlyRootFilesystem: true`, and `capabilities.drop: ["ALL"]`.
* **Availability:** Configure `readinessProbe`, `livenessProbe`, `terminationGracePeriodSeconds`, and `PodDisruptionBudget` (`minAvailable` or `maxUnavailable`) for multi-replica workloads.
* **Secrets & GitOps:** Never commit `kind: Secret` with base64 credentials; use `ExternalSecret` (External Secrets Operator) and GitOps reconciliation (ArgoCD/Flux).
* **Validation:** Run `kubeconform`, `helm lint`, `kustomize build`, or `kubectl --dry-run=server` before applying changes.
