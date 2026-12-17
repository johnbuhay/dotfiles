#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
OS_NAME="$(uname -s)"

log() { printf "\033[1;34m[dotfiles]\033[0m %s\n" "$1"; }
warn() { printf "\033[1;33m[warn]\033[0m %s\n" "$1"; }

link_file() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -L "$dst" ]]; then
    rm -f "$dst"
  elif [[ -e "$dst" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/"
    warn "Backed up existing $dst -> $BACKUP_DIR/"
  fi
  ln -s "$src" "$dst"
  log "Linked $dst -> $src"
}

log "Installing dotfiles from $DOTFILES_DIR on $OS_NAME..."

# 1. Shell & Oh My Posh
mkdir -p "$HOME/.config/shell" "$HOME/.config/oh-my-posh"
link_file "$DOTFILES_DIR/shell/zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/shell/bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/shell/exports.sh" "$HOME/.config/shell/exports.sh"
link_file "$DOTFILES_DIR/shell/aliases.sh" "$HOME/.config/shell/aliases.sh"
link_file "$DOTFILES_DIR/shell/functions.sh" "$HOME/.config/shell/functions.sh"
link_file "$DOTFILES_DIR/shell/prompt.sh" "$HOME/.config/shell/prompt.sh"
link_file "$DOTFILES_DIR/oh-my-posh/sre.omp.json" "$HOME/.config/oh-my-posh/sre.omp.json"

# 2. Git & SSH
mkdir -p "$HOME/.config/git" "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
link_file "$DOTFILES_DIR/git/config" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/git/ignore_global" "$HOME/.config/git/ignore"
link_file "$DOTFILES_DIR/ssh/config" "$HOME/.ssh/config"
chmod 600 "$DOTFILES_DIR/ssh/config"

# 3. CLIs in ~/.local/bin
mkdir -p "$HOME/.local/bin"
chmod +x "$DOTFILES_DIR/bin/manage-skills" "$DOTFILES_DIR/bin/npx-skills"
link_file "$DOTFILES_DIR/bin/manage-skills" "$HOME/.local/bin/manage-skills"
link_file "$DOTFILES_DIR/bin/npx-skills" "$HOME/.local/bin/npx-skills"

# 4. Canonical AI Agents & Skills (~/.agents)
mkdir -p "$HOME/.agents/skills" "$HOME/.claude/hooks" "$HOME/.claude/commands" "$HOME/.gemini"
link_file "$DOTFILES_DIR/agents/AGENTS.md" "$HOME/.agents/AGENTS.md"
link_file "$DOTFILES_DIR/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_file "$DOTFILES_DIR/agents/AGENTS.md" "$HOME/.gemini/GEMINI.md"

for skill_dir in "$DOTFILES_DIR"/agents/skills/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  link_file "$skill_dir" "$HOME/.agents/skills/$skill_name"
done

# Sync symlinks across ~/.claude/skills, ~/.gemini/skills, ~/.cursor/skills, ~/.copilot/skills
python3 "$DOTFILES_DIR/bin/manage-skills" --root "$HOME/.agents" sync

# 5. Claude Code Configs, Hooks & Slash Commands
chmod +x "$DOTFILES_DIR/claude/hooks/"*.py
link_file "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
link_file "$DOTFILES_DIR/claude/mcp.template.json" "$HOME/.claude/mcp.template.json"
link_file "$DOTFILES_DIR/1password/env.tpl" "$HOME/.claude/.env.tpl"

for hook_file in "$DOTFILES_DIR"/claude/hooks/*.py; do
  [[ -f "$hook_file" ]] || continue
  link_file "$hook_file" "$HOME/.claude/hooks/$(basename "$hook_file")"
done

for cmd_file in "$DOTFILES_DIR"/claude/commands/*.md; do
  [[ -f "$cmd_file" ]] || continue
  link_file "$cmd_file" "$HOME/.claude/commands/$(basename "$cmd_file")"
done

# 6. OS-Specific Setup
if [[ "$OS_NAME" == "Darwin" ]]; then
  ITERM_DYNAMIC_DIR="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
  mkdir -p "$ITERM_DYNAMIC_DIR"
  link_file "$DOTFILES_DIR/iterm2/sre-profile.json" "$ITERM_DYNAMIC_DIR/sre-profile.json"
  log "Linked iTerm2 Dynamic Profile (MesloLGS Nerd Font)."
  if command -v brew >/dev/null 2>&1 && [[ "${SKIP_BREW:-0}" != "1" ]]; then
    log "To install/update macOS packages & MesloLGS Nerd Font, run: brew bundle --file=$DOTFILES_DIR/Brewfile"
  fi
elif [[ "$OS_NAME" == "Linux" ]]; then
  if ! command -v oh-my-posh >/dev/null 2>&1; then
    warn "oh-my-posh not found. Install via: curl -s https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin"
  fi
fi

log "Installation complete. Open a new terminal session or source your shell rc file."
