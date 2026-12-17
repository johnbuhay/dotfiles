#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Skipping macOS defaults on $(uname -s)"
  exit 0
fi

# Keyboard: fast repeat rate for terminal & editor navigation
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Disable smart quotes and smart dashes (prevents broken YAML/JSON/code pastes)
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# Finder: show hidden files, file extensions, path bar, and status bar
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Screenshots: save to ~/Screenshots as PNG without drop shadow
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true

# Dock: autohide quickly
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0.1

killall Finder Dock SystemUIServer >/dev/null 2>&1 || true
echo "Applied macOS developer defaults."
