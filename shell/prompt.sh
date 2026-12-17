# shellcheck disable=SC2148
# Initialize Oh My Posh across zsh (macOS) and bash (Ubuntu)
if command -v oh-my-posh >/dev/null 2>&1 && [[ -f "$HOME/.config/oh-my-posh/sre.omp.json" ]]; then
  if [[ -n "${ZSH_VERSION:-}" ]]; then
    eval "$(oh-my-posh init zsh --config "$HOME/.config/oh-my-posh/sre.omp.json")"
  elif [[ -n "${BASH_VERSION:-}" ]]; then
    eval "$(oh-my-posh init bash --config "$HOME/.config/oh-my-posh/sre.omp.json")"
  fi
fi
