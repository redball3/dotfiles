#!/usr/bin/env bash
# install_linux.sh — Linux (CachyOS/Arch) specific package installation

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

log() { echo "==> $*"; }

read_packages() {
    grep -v '^\s*#' "$1" | grep -v '^\s*$' || true
}

base=$(read_packages "$DOTFILES_DIR/dependencies/base_dependencies")
linux_extra=$(read_packages "$DOTFILES_DIR/dependencies/linux_packages")
log "Installing pacman packages..."
# shellcheck disable=SC2086
sudo pacman -S --needed --noconfirm $base $linux_extra

if [ -s "$DOTFILES_DIR/dependencies/cachyos" ]; then
    pkgs=$(read_packages "$DOTFILES_DIR/dependencies/cachyos")
    log "Installing CachyOS extra packages..."
    # shellcheck disable=SC2086
    sudo pacman -S --needed --noconfirm $pkgs
fi

if [ -s "$DOTFILES_DIR/dependencies/cachyos_paru" ] && command -v paru &>/dev/null; then
    pkgs=$(read_packages "$DOTFILES_DIR/dependencies/cachyos_paru")
    log "Installing CachyOS paru packages..."
    # shellcheck disable=SC2086
    paru -S --needed --noconfirm $pkgs
fi

if ! command -v flatpak &>/dev/null; then
    log "Installing flatpak..."
    sudo pacman -S --needed --noconfirm flatpak
fi
flatpak_apps=$(read_packages "$DOTFILES_DIR/dependencies/linux_flatpak")
log "Installing flatpak apps..."
# shellcheck disable=SC2086
flatpak install -y flathub $flatpak_apps
