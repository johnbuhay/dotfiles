# SRE & Platform Engineering Dotfiles (`dotfiles`)

Portable, zero-secret workstation and AI agent configuration for **macOS Apple Silicon (M5)** and **Ubuntu Linux**, built for a Principal Full-Stack & Site Reliability Engineer working across **Go, Python 3.12+, native containers, Kubernetes/CNCF, GitHub, Atlassian JIRA/Confluence, Slack, and 1Password**.

## Repository Structure

```text
dotfiles/
├── install.sh                    # Idempotent macOS & Ubuntu bootstrapper (with automatic backups)
├── Brewfile                      # macOS Homebrew packages, casks, iTerm2 & MesloLGS Nerd Font
├── agents/
│   ├── AGENTS.md                 # Canonical engineering persona & standards
│   └── skills/                   # 7 shared SKILL.md modules (Claude, Gemini, Cursor, Copilot)
├── bin/
│   ├── manage-skills             # Zero-dependency Python CLI (sync, status, diverge, diff, promote, check)
│   └── npx-skills                # Ephemeral container runner for `npx skills` (zero host Node bloat)
├── claude/
│   ├── settings.json             # Secret read denials + PreToolUse/PostToolUse hooks
│   ├── mcp.template.json         # GitHub, Atlassian (JIRA/Confluence) & Slack MCP config
│   ├── hooks/                    # guardrail.py (safety gate) & autoformat.py (gofmt + ruff)
│   └── commands/                 # /triage-jira & /postmortem slash commands
├── git/                          # SSH commit signing via 1Password + global gitignore
├── .gitignore                    # project gitignore
├── iterm2/sre-profile.json       # iTerm2 Dynamic Profile (MesloLGS Nerd Font + K8s log triggers)
├── macos/defaults.sh             # Developer macOS Finder, Dock, key-repeat & smart-quote defaults
├── oh-my-posh/sre.omp.json       # Cross-platform prompt (Git, K8s prod/stage colors, Go, Python)
├── shell/                        # Shared exports, aliases, functions, prompt, zshrc & bashrc
├── ssh/config                    # 1Password SSH agent & ControlMaster multiplexing
├── 1password/env.tpl             # Safe op:// secret references (zero plaintext secrets)
└── .github/workflows/            # CI validation (ShellCheck, Ruff, JSON, skills check, secret scan)
```

## Quick Start

### 1. macOS (Apple Silicon)
```bash
git clone <your-private-dotfiles-repo> ~/dotfiles
cd ~/dotfiles
brew bundle --file=Brewfile
./install.sh
./macos/defaults.sh
```
Open **iTerm2** → **Settings → Profiles** and set **SRE Principal (M5)** as your default profile.

### 2. Ubuntu Linux
```bash
git clone <your-private-dotfiles-repo> ~/dotfiles
cd ~/dotfiles
curl -s https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
oh-my-posh font install Meslo
./install.sh
```

### 3. Before Pushing to GitHub
1. Update `name`, `email`, and `signingkey` in `git/config` with your 1Password SSH public key.
2. Adjust the `op://` vault paths in `1password/env.tpl` to match your 1Password vault names.
3. Launch Claude Code with runtime secrets injected strictly into memory:
   ```bash
   op-claude
   ```

## Resources:
  - https://dotfiles.github.io/
