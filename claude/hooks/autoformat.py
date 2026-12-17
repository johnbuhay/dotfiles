#!/usr/bin/env python3
"""Claude Code PostToolUse hook to auto-format edited Go and Python files."""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path


def main() -> int:
    try:
        payload = json.load(sys.stdin)
    except json.JSONDecodeError:
        return 0

    tool_input = payload.get("tool_input", {})
    file_path = tool_input.get("file_path", "") if isinstance(tool_input, dict) else ""
    if not file_path:
        return 0

    path = Path(file_path)
    if not path.is_file():
        return 0

    if path.suffix == ".go" and shutil.which("gofmt"):
        subprocess.run(["gofmt", "-w", str(path)], check=False)
    elif path.suffix == ".py" and shutil.which("ruff"):
        subprocess.run(["ruff", "format", "--quiet", str(path)], check=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
