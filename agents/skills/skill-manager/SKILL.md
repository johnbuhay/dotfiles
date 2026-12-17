---
name: skill-manager
description: Maintain, sync, diverge, diff, promote, and validate cross-agent SKILL.md definitions using manage-skills.
---

# Cross-Agent Skill Manager

* Canonical skills live in `.agents/skills/<skill-name>/SKILL.md` (repo) or `~/.agents/skills/<skill-name>/SKILL.md` (global).
* Run `skills sync` after creating or updating a canonical skill to link it to Claude, Gemini, Cursor, and Copilot.
* Run `skills diverge <skill> <agent>` before customizing a skill for a single model, and `skills diff <skill>` / `skills promote <skill> <agent>` to merge improvements back.
* Always run `skills check` before committing changes to verify YAML frontmatter and symlink health.
