[ -d "$HOME/.config/git" ]; echo Skip git, already configured; return 0
# Git
mkdir -p "$HOME/.config/git"

link_file "$DOTFILES_DIR/git/config" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/git/allowed_signers" "$HOME/.config/git/allowed_signers"
link_file "$DOTFILES_DIR/git/ignore_global" "$HOME/.config/git/ignore"
link_file "$DOTFILES_DIR/git/aliases" "$HOME/.config/git/aliases"
link_file "$DOTFILES_DIR/git/fzf" "$HOME/.config/git/fzf"
