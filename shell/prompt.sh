
OH_MY_POSH_OPTS="--config=cloud-native-azure"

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
eval "$(oh-my-posh init $_SHELL ${OH_MY_POSH_OPTS:-})"
