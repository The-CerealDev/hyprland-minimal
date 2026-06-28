# Hyprland Minimal

Stripped-down Hyprland config based on [KoolDots](https://github.com/LinuxBeginnings/Hyprland-Dots). Kept what matters, cut the bloat.

## What's Included

**Config files:**
- `hyprland.conf` - Main entry point
- `Keybinds.conf` - All keybinds (window management, workspaces, media, screenshots)
- `UserAnimations.conf` - Clean animation curves
- `UserDecorations.conf` - Borders, blur, opacity
- `01-UserDefaults.conf` - Default terminal/file manager

**Scripts (15 total):**
| Script | Purpose |
|--------|---------|
| `startup.sh` | Launch apps at boot |
| `ChangeLayout.sh` | Switch dwindle/master/monocle |
| `Volume.sh` | Volume control + notifications |
| `MediaCtrl.sh` | Play/pause/next/prev |
| `ScreenShot.sh` | Screenshots via hyprshot |
| `ClipManager.sh` | Clipboard history via cliphist |
| `Hyprsunset.sh` | Night light toggle |
| `RofiSearch.sh` | Web search from rofi |

**Removed (bloat):**
- 70+ unused scripts (emoji picker, rainbow borders, weather, theme selectors, etc.)
- 16 animation presets
- Lua mode detection
- Fancy wallpaper effects
- AGS/Quickshell overview
- All the `dots-tui` stuff

## Keybinds

| Bind | Action |
|------|--------|
| `SUPER + D` | App launcher (rofi) |
| `SUPER + Return` | Terminal |
| `SUPER + E` | File manager |
| `SUPER + Q` | Close window |
| `SUPER + SPACE` | Toggle float |
| `SUPER + ALT + L` | Toggle layout |
| `SUPER + 1-0` | Switch workspace |
| `SUPER + SHIFT + 1-0` | Move window to workspace |
| `SUPER + arrows` | Focus window |
| `SUPER + CTRL + arrows` | Move window |
| `SUPER + ALT + arrows` | Swap window |
| `SUPER + SHIFT + arrows` | Resize window |
| `SUPER + G` | Toggle group |
| `SUPER + N` | Night light |
| `SUPER + ALT + V` | Clipboard |
| `Print` | Screenshot |
| `CTRL + ALT + L` | Lock screen |
| `CTRL + ALT + P` | Power menu |

## Install

```bash
# Backup existing config
cp -r ~/.config/hypr ~/.config/hypr.bak

# Clone and install
git clone https://github.com/The-CerealDev/hyprland-minimal.git
cp -r hyprland-minimal/.config/hypr ~/.config/hypr

# Install dependencies
sudo pacman -S hyprland rofi-wayland waybar swaync hyprshot hyprlock hypridle playerctl pamixer wl-clipboard

# Logout and select Hyprland
```

## Dependencies

- `hyprland` - Compositor
- `rofi-wayland` - App launcher
- `waybar` - Status bar
- `swaync` - Notifications
- `hyprshot` - Screenshots
- `hyprlock` / `hypridle` - Lock screen
- `playerctl` - Media controls
- `pamixer` - Volume control
- `wl-clipboard` - Clipboard
- `cliphist` - Clipboard history
- `hyprsunset` - Night light (optional)

## Credits

Based on [KoolDots by LinuxBeginnings](https://github.com/LinuxBeginnings/Hyprland-Dots). Stripped to essentials.
