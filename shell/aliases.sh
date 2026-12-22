# shellcheck disable=SC2148

## Content in folders
### Getting info from a position in a folder.
alias ll='ls -lah'
alias lf='ls -alF'
alias la='ls -A'
alias ls='ls -CF'
alias lh='ls -ahlt'
alias lu='du -sh * | sort -h'
alias lt='ls -t -1 -l'
alias lc='find . -type f | wc -l'
alias ld='ls -d */'

# Navigation & Core
alias ..="cd .."
alias ...="cd ../.."
alias 3d="cd ../../.."
alias 4d="cd ../../../.."
alias 5d="cd ../../../../.."
alias 6d="cd ../../../../../.."
alias 7d="cd ../../../../../../.."
alias grep="grep --color=auto"
alias ports='nmap localhost'
alias al="echo '------------ Your current aliases are: ------------'; alias"

## Files, folders and resources
alias fh='find . -name '
alias mnt="mount | awk -F' ' '{ printf \"%s\t%s\n\",\$1,\$3; }' | column -t | egrep ^/dev/ | sort"
if [[ "$OSTYPE" == darwin* ]]; then
  alias df="df -h"
  alias exp='open .'
  alias std="stat -f '%Sm - %N' -t '%Y-%m-%d %H:%M:%S' * | sort -r"
else
  alias df="df -Tha --total"
  alias exp='nautilus .'
  alias std="stat -c '%y - %n' * | sort -r -t'-' -k1,1"
fi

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

# ascii splash
alias clear='clear && printLogo'

# navigation
alias dot="cd ${HOME}/.dotfiles"
alias ws="cd ${HOME}/workspace"
