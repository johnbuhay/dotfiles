# shellcheck disable=SC2148

# Navigation & Core
alias ll="ls -lah"
alias la="ls -A"
alias ..="cd .."
alias ...="cd ../.."
alias grep="grep --color=auto"

# Git
alias gs="git status -sb"
alias gd="git diff"
alias gds="git diff --staged"
alias gl="git log --oneline --graph --decorate -20"
alias gp="git pull --rebase --autostash"

# Kubernetes & CNCF
alias k="kubectl"
alias kgp="kubectl get pods"
alias kga="kubectl get all"
alias kctx="kubectx"
alias kns="kubens"

# Cross-Agent Skills Helpers
alias skills-status="skills status"
alias skills-sync="skills sync"
alias skills-diff="skills diff"
alias skills-check="skills check"
alias gskills-status="gskills status"
alias gskills-sync="gskills sync"
alias gskills-check="gskills check"
