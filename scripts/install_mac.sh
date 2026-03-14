#!/usr/bin/env bash
# install_mac.sh — macOS-specific package installation

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

log() { echo "==> $*"; }
log_skip() { echo "--- $* (skipping)"; }

read_packages() {
    grep -v '^\s*#' "$1" | grep -v '^\s*$' || true
}

if ! command -v brew &>/dev/null; then
    log "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [ -f /opt/homebrew/bin/brew ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    log_skip "Homebrew already installed"
fi

pkgs=$(read_packages "$DOTFILES_DIR/dependencies/base_dependencies")$'\n'$(read_packages "$DOTFILES_DIR/dependencies/mac_packages")
log "Installing Homebrew packages..."
# shellcheck disable=SC2086
brew install $pkgs

casks=$(read_packages "$DOTFILES_DIR/dependencies/mac_casks")
log "Installing Homebrew casks..."
# shellcheck disable=SC2086
brew install --cask $casks
