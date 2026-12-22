
# Theme: ~/.config/oh-my-posh/<name>.omp.json. Swap with OH_MY_POSH_THEME=sre (or edit here).
# The theme file is read at runtime, so edits to it apply without rebuilding the init cache.
OH_MY_POSH_THEME="${OH_MY_POSH_THEME:-cloud-native-azure}"
if [[ -f "$HOME/.config/oh-my-posh/${OH_MY_POSH_THEME}.omp.json" ]]; then
  OH_MY_POSH_OPTS="--config=$HOME/.config/oh-my-posh/${OH_MY_POSH_THEME}.omp.json"
else
  OH_MY_POSH_OPTS="--config=${OH_MY_POSH_THEME}" # bundled theme name (fetched from GitHub)
fi

# shellcheck disable=SC2148
# Initialize Oh My Posh across zsh (macOS) and bash (Ubuntu)
# if command -v oh-my-posh >/dev/null 2>&1 && [[ -f "$HOME/.config/oh-my-posh/sre.omp.json" ]]; then
#   if [[ -n "${ZSH_VERSION:-}" ]]; then
#     OH_MY_POSH_OPTS="--config="$HOME/.config/oh-my-posh/sre.omp.json")"
#   elif [[ -n "${BASH_VERSION:-}" ]]; then
#     OH_MY_POSH_OPTS="--config="$HOME/.config/oh-my-posh/sre.omp.json")"
#   fi
# fi

_SHELL="$(basename ${SHELL})"

# zsh: cache the `oh-my-posh init` output (saves ~50ms per shell). The cache is
# rebuilt when the oh-my-posh binary is newer than it, when OH_MY_POSH_OPTS
# changes (it is part of the file name), or when the script it sources is gone.
# Delete ~/.cache/oh-my-posh/init-zsh-*.zsh to force a rebuild.
if [[ -n "${ZSH_VERSION:-}" ]]; then
  _omp_bin="$(command -v oh-my-posh)"
  _omp_cache="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-posh/init-zsh-${OH_MY_POSH_OPTS//[^A-Za-z0-9._-]/_}.zsh"
  _omp_build() {
    mkdir -p "${_omp_cache:h}" &&
      oh-my-posh init zsh ${OH_MY_POSH_OPTS:-} | sed 's/export POSH_SESSION_ID="[^"]*"; //' >"${_omp_cache}.$$" &&
      mv "${_omp_cache}.$$" "$_omp_cache"
  }
  [[ -s "$_omp_cache" && ! "$_omp_bin" -nt "$_omp_cache" ]] || _omp_build
  # the session id must be unique per shell, so it is set here, not cached
  export POSH_SESSION_ID="$$-$RANDOM$RANDOM"
  source "$_omp_cache" || { _omp_build && source "$_omp_cache"; }
  unset _omp_bin _omp_cache
  unfunction _omp_build
else
  eval "$(oh-my-posh init $_SHELL ${OH_MY_POSH_OPTS:-})"
fi
