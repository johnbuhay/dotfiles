[ -d "$HOME/.config/shell" ] && {echo Skip shell, already configured; return 0}

mkdir -p "$HOME/.config/shell"

link_file "$DOTFILES_DIR/shell/zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/shell/bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/shell/exports.sh" "$HOME/.config/shell/exports.sh"
link_file "$DOTFILES_DIR/shell/aliases.sh" "$HOME/.config/shell/aliases.sh"
link_file "$DOTFILES_DIR/shell/functions.sh" "$HOME/.config/shell/functions.sh"
link_file "$DOTFILES_DIR/shell/prompt.sh" "$HOME/.config/shell/prompt.sh"
