# shellcheck disable=SC2148
# Run manage-skills against repo (.agents/skills) or fallback to global (~/.agents/skills)
skills() {
  if [[ -x "./scripts/manage-skills" ]]; then
    ./scripts/manage-skills "$@"
  elif [[ -d ".agents/skills" ]]; then
    manage-skills "$@"
  else
    manage-skills --root "$HOME/.agents" "$@"
  fi
}

# Always target global ~/.agents/skills
gskills() {
  manage-skills --root "$HOME/.agents" "$@"
}

# Launch Claude Code with 1Password secrets injected into memory only
op-claude() {
  if command -v op >/dev/null 2>&1 && [[ -f "$HOME/.claude/.env.tpl" ]]; then
    op run --env-file="$HOME/.claude/.env.tpl" -- claude "$@"
  else
    claude "$@"
  fi
}

# Inspect container image architectures (arm64 vs amd64)
img-arch() {
  local img="${1:?Usage: img-arch <image:tag>}"
  docker manifest inspect "$img" 2>/dev/null | jq -r '.manifests[]? | "\(.platform.os)/\(.platform.architecture)"' || echo "Unable to inspect $img"
}

# Check what process is bound to a TCP port
portcheck() {
  local port="${1:?Usage: portcheck <port>}"
  lsof -nP -iTCP:"$port" -sTCP:LISTEN
}
