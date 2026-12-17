---
name: macos-containers-and-ci
description: Build multi-architecture (arm64/amd64) containers on macOS Apple Silicon and author secure, traceable GitHub Actions workflows.
---

# macOS Containers & GitHub Actions Standards

* **Multi-Arch Parity:** Always build and publish multi-platform manifests (`linux/amd64,linux/arm64`) so containers built on macOS Apple Silicon (M5) run identically on Linux Kubernetes nodes.
* **Minimal Images:** Use multi-stage builds with `gcr.io/distroless/static-debian12` (Go) or slim pinned digests (Python), running as a non-root numeric UID (`65532`).
* **GitHub Actions Security:** Pin third-party actions to full commit SHAs (`uses: actions/checkout@<sha> # v4`), declare minimal top-level `permissions: contents: read`, and use OIDC instead of long-lived cloud keys.
* **Traceability:** Include JIRA issue keys (`PROJ-123`) in branch names, Conventional Commits, and PR descriptions.
