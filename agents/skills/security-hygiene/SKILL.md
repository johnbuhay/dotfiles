---
name: security-hygiene
description: Enforce secret protection, least-privilege access, and destructive-command confirmation guardrails across all agent actions.
---

# Security & Secret Hygiene Guardrail

* **Zero Secret Exposure:** Never read, echo, log, or commit `.env`, `*.pem`, `*.key`, or API tokens. Reference secrets via 1Password (`op://`) or Kubernetes `ExternalSecret`.
* **Safe Defaults:** Use parameterized SQL queries, validate external inputs, and bind local dev servers to `127.0.0.1` unless explicitly requested otherwise.
* **Human Confirmation Gate:** Always stop and ask before running or suggesting destructive operations (`rm -rf`, `git push --force`, `kubectl delete`, `kubectl drain`, `helm uninstall`, `DROP TABLE`).
