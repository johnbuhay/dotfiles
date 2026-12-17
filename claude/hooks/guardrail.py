#!/usr/bin/env python3
"""Claude Code PreToolUse hook to block destructive shell commands."""

from __future__ import annotations

import json
import re
import sys

BLOCKED_PATTERNS: list[tuple[str, str]] = [
    (r"\brm\s+-[a-zA-Z]*r[a-zA-Z]*f\b", "Recursive force delete (rm -rf) requires manual execution."),
    (r"\bgit\s+push\b.*(?:--force|-f)\b", "Force-pushing requires explicit manual confirmation."),
    (r"\bkubectl\s+(?:delete|drain|cordon)\b", "Mutating cluster state via kubectl delete/drain is blocked."),
    (r"\bhelm\s+uninstall\b", "Uninstalling Helm releases is blocked in automated hooks."),
    (r"\bDROP\s+(?:TABLE|DATABASE)\b", "Destructive SQL DDL statements are blocked."),
]


def main() -> int:
    try:
        payload = json.load(sys.stdin)
    except json.JSONDecodeError:
        return 0

    tool_input = payload.get("tool_input", {})
    command = tool_input.get("command", "") if isinstance(tool_input, dict) else ""
    if not command:
        return 0

    for pattern, reason in BLOCKED_PATTERNS:
        if re.search(pattern, command, re.IGNORECASE):
            print(f"Blocked by SRE guardrail: {reason}", file=sys.stderr)
            return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
