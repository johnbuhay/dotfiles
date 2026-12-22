# shellcheck disable=SC2148
#
printLogo() {
  cat ${HOME}/workspace/assets/ascii.logo
}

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

# Door to workspace from anywhere
# ws() {
#   cd ${HOME}/workspace
# }

# dot() {
#   cd "${HOME}/.dotfiles}"
# }

# install_s() {
#   usrbin_dir=${HOME}/bin
#   scripts_dir="${1:-${HOME}/dotfiles}"

#   [ -d "$usrbin_dir" ] || mkdir -pv $usrbin_dir


#   scripts_list=$(find $scripts_dir -type f -name "*.sh")

#   for each in $scripts_list; do
#     script_exec=$(basename $each| sed 's@.sh@@g')
#     [ -f $usrbin_dir/$script_exec ] || ln -sv $each $usrbin_dir/${script_exec}
#   done

#   rm -v $usrbin_dir/install-scripts
# }

kdbg() { kubectl debug -n "${1:-K8S_NAMESPACE}" "${2:-K8S_POD}" -it --image="${3:-nicolaka/netshoot}" }

screensaver() { open /System/Library/CoreServices/ScreenSaverEngine.app }
