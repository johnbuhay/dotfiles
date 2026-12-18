[ -d "$HOME/.config/oh-my-posh" ]; echo Skip oh-my-posh, already configured; return 0

mkdir -p "$HOME/.config/oh-my-posh"
link_file "$DOTFILES_DIR/oh-my-posh/sre.omp.json" "$HOME/.config/oh-my-posh/sre.omp.json"
