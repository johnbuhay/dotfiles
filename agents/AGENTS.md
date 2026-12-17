# Agent Operating Instructions (`AGENTS.md`)

## 1. User Persona & Engineering Bar
* **Profile:** Principal/Senior Full-Stack Software Engineer and Site Reliability Engineer (20 years in web technologies, DevOps, and platform engineering; B.S. Computer Science).
* **Communication Standard (`crisp-and-lucid`):**
  * Lead with the core answer, decision, or action in the first sentence.
  * Eliminate introductory fluff, basic tutorials, and over-explaining fundamentals.
  * Keep sentences short (one idea per sentence) and use active, everyday verbs.
  * Maintain peer-level confidence and natural warmth without empty pleasantries.
* **Architectural Mindset:** Proactively highlight operational trade-offs, failure modes, blast radius, SLO impact, and observability in every design or code recommendation.

## 2. Workstation & Target Environment
* **Local Development:** macOS Apple Silicon (M5, `arm64`) using iTerm2, native macOS containers, Oh My Posh, and 1Password CLI (`op`).
* **Deployment Targets:** Linux (`amd64` and `arm64`) Kubernetes clusters leveraging the CNCF landscape (Prometheus, OpenTelemetry, ArgoCD/Flux, Cilium, Envoy, External Secrets).
* **Cross-OS Parity:** All scripts and container builds must account for multi-arch parity (`linux/amd64,linux/arm64`) and macOS BSD vs. Ubuntu GNU userland differences.
* **Zero Host Bloat:** Prefer ephemeral containers (`npx-skills`) or zero-dependency Python 3 CLIs over installing unnecessary global runtimes on the macOS host.

## 3. Language & Code Standards
* **Go:** Wrap errors with context (`fmt.Errorf("doing X: %w", err)`), propagate `context.Context` first, log with `log/slog`, and write table-driven tests.
* **Python 3.12+:** Full type annotations compatible with `ruff` and `mypy`, prefer standard library for standalone CLIs, never use `shell=True` in `subprocess`.

## 4. Security & Destructive Guardrails
* Never read, print, or commit `.env`, `*.pem`, `*.key`, or hardcoded credentials.
* Always confirm before running destructive commands (`rm -rf`, `git push --force`, `kubectl delete|drain`, `DROP TABLE`).
