# HYPRLAND (CachyOS Lua Setup)

Personal dotfiles for **Hyprland (Lua configuration)** on **CachyOS**, featuring a glassmorphic Rofi launcher, a dual-monitor visual wallpaper switcher powered by `awww`, and Alacritty terminal configs.

## Features
- **Glassmorphic Rofi App Launcher (`Super + Space`)**: Translucent dark palette (`JetBrainsMono Nerd Font Mono`), layered rounded corners, and `Apps` / `Run` / `Windows` mode tabs.
- **Visual Dual-Monitor Wallpaper Switcher (`Super + W`)**: Generates rounded-corner thumbnails via ImageMagick and lets you apply wallpapers to **Both Monitors**, **DP-3 (165Hz)**, or **HDMI-A-1 (60Hz)** via `awww`.
- **Alacritty Config**: Clean terminal configuration under `.config/alacritty/alacritty.toml`.

## Quick Restore on a Fresh CachyOS Install

```bash
git clone https://github.com ~/HYPRLAND
cd ~/HYPRLAND
./install.sh
```

## Keybinds

| Shortcut | Action |
| :--- | :--- |
| `Super + Space` | Toggle Rofi application launcher |
| `Super + W` | Open Rofi visual wallpaper picker & monitor selector |

## Wallpaper Directory
Place wallpapers inside `/mnt/Additional/Wallpapers` (`.jpg`, `.jpeg`, `.png`, `.webp`) or update `WALL_DIR` in `.config/hypr/scripts/wall-picker.sh`.
