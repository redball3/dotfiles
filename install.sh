#!/usr/bin/env bash
# install.sh — OS-agnostic dotfiles installer
# Supports: macOS (Homebrew + cask) and CachyOS/Arch Linux (pacman + paru + flatpak)

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS="$(uname -s)"

log() { echo "==> $*"; }

log "Detected OS: $OS"

case "$OS" in
    Darwin)
        bash "$DOTFILES_DIR/scripts/install_mac.sh"
        ;;
    Linux)
        bash "$DOTFILES_DIR/scripts/install_linux.sh"
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

log "Running custom installs (Go, Coursier)..."
bash "$DOTFILES_DIR/dependencies/custom_installs"

log "Creating symlinks..."
bash "$DOTFILES_DIR/symlink"

log "Done! Open a new shell to apply changes."
