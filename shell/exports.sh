# shellcheck disable=SC2148
# Shared POSIX environment variables (macOS & Ubuntu)
export EDITOR="vim"
export VISUAL="vim"
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# Path priorities
export GOPATH="$HOME/go"
export PATH="$HOME/.local/bin:$GOPATH/bin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:$PATH"

# 1Password SSH Agent socket
if [[ "$(uname -s)" == "Darwin" ]]; then
  OP_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
  [[ -S "$OP_SOCK" ]] && export SSH_AUTH_SOCK="$OP_SOCK"
elif [[ -S "$HOME/.1password/agent.sock" ]]; then
  export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
fi

# Kubernetes & Go defaults
export KUBE_EDITOR="$EDITOR"
export CLICOLOR=1
