#!/usr/bin/env bash
set -e

echo "==> Installing curated repository packages..."
if [ -f pkglist-repo.txt ]; then
    sudo pacman -S --needed --noconfirm - < pkglist-repo.txt
fi

echo "==> Installing AUR packages..."
if [ -s pkglist-aur.txt ]; then
    if command -v paru >/dev/null 2>&1; then
        paru -S --needed --noconfirm - < pkglist-aur.txt
    elif command -v yay >/dev/null 2>&1; then
        yay -S --needed --noconfirm - < pkglist-aur.txt
    else
        echo "Warning: Neither paru nor yay found; skipping AUR packages."
    fi
fi

BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
echo "==> Backing up existing configs (if any) to $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR"
for dir in alacritty hypr rofi; do
    if [ -d "$HOME/.config/$dir" ]; then
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
done

echo "==> Deploying Hyprland, Rofi, and Alacritty configs..."
mkdir -p "$HOME/.config"
cp -r .config/* "$HOME/.config/"
chmod +x "$HOME/.config/hypr/scripts/"*.sh

echo "==> Starting awww-daemon..."
pgrep -x awww-daemon >/dev/null || nohup awww-daemon >/dev/null 2>&1 &

echo "==> Done! Reload Hyprland with: hyprctl reload"
