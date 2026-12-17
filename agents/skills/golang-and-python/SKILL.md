---
name: golang-and-python
description: Enforce idiomatic Go and Python 3.12+ engineering standards for services, CLIs, and Kubernetes controllers.
---

# Go & Python 3.12+ Engineering Standards

## Go Conventions
* Wrap errors with operational context: `fmt.Errorf("operation context: %w", err)`.
* Pass `ctx context.Context` as the first parameter across all I/O, RPC, and client boundaries.
* Use `log/slog` with structured key-value fields; never log secrets or raw tokens.
* Write table-driven unit tests (`t.Run`, `t.Parallel()`) covering edge and failure paths.

## Python 3.12+ Conventions
* Annotate all function signatures with built-in generics (`list[str]`, `dict[str, Any]`, `X | None`).
* Format and lint to `ruff` and `mypy` strict standards.
* For standalone operational scripts, rely on Python standard library (`pathlib`, `subprocess`, `argparse`) to keep dependencies at zero.
* Never pass `shell=True` to `subprocess.run`; always set explicit timeouts on HTTP/network clients.
