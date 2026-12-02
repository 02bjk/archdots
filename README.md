# archdots

<p align="center">
  <a href="https://archlinux.org/"><img src="https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white" alt="Arch Linux"></a>
  <a href="https://github.com/niri-wm/niri"><img src="https://img.shields.io/badge/Niri-252525?style=for-the-badge&logo=niri&logoColor=white" alt="Niri"></a>
  <a href="https://github.com/hyprwm/Hyprland"><img src="https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black" alt="Hyprland"></a>
</p>

Personal Arch Linux dotfiles for **Niri** and **Hyprland**, with matching [Noctalia](https://github.com/noctalia-dev/noctalia) configurations, shared application settings, and an interactive installation script.

![Desktop preview](assets/preview.png)

> These are personal system configurations. Review the scripts and package list before applying them to your machine; the installer makes system-level changes.

## What's included

| Path | Description |
| --- | --- |
| `niri/niri/` | Niri configuration (`config.kdl`) and modular settings such as key bindings and window rules. |
| `niri/noctalia/` | Noctalia configuration for the Niri setup. |
| `hyprland/hypr/` | Hyprland configuration, including Lua-based configuration files and related components. |
| `hyprland/noctalia/` | Noctalia configuration, hooks, and helper scripts for Hyprland. |
| `conf/fastfetch/` | Fastfetch configuration. |
| `conf/kitty/` | Kitty terminal configuration. |
| `conf/nvim/` | Neovim configuration, Lua modules, and LSP settings. |
| `bash/` | Bash shell configuration. |
| `bin/` | Package manifest, package installation helper, and `sysupdate` utility. |
| `Anya-cursors/` | Included Anya cursor theme. |
| `archdots-install.sh` | Interactive system and dotfiles installer. |

## Window-manager configurations

Choose one of the two compositor setups during installation:

- **Niri** — configuration files are in `niri/niri/`; the matching Noctalia settings are in `niri/noctalia/`.
- **Hyprland** — configuration files are in `hyprland/hypr/`; the matching Noctalia settings are in `hyprland/noctalia/`.


## Keyboard shortcuts

The following are the main day-to-day shortcuts from the supplied Hyprland and Niri keybinding configurations. `Super` refers to the Windows/Super key. The Niri configuration uses `Mod` (Super on a TTY session, as described in the config comments).

### Hyprland

#### Launching and session controls

| Shortcut | Action |
| --- | --- |
| `Super` + `Space` | Open the Noctalia application launcher. |
| `Alt` + `Tab` | Open the Noctalia window switcher. |
| `Super` + `X` | Open the Noctalia session panel. |
| `Super` + `L` | Lock the screen with `hyprlock`. |
| `Super` + `Q` | Open Kitty terminal. |
| `Super` + `E` | Open Nautilus file manager. |
| `Alt` + `L/B/F` | Launch Browser. |
| `Super` + `,` | Toggle Noctalia settings. |
| `Super` + `Shift` + `V` | Toggle the Noctalia clipboard panel. |
| `Super` + `M` | Run `hyprshutdown` if installed; otherwise exit the compositor. |

#### Window and workspace management

| Shortcut | Action |
| --- | --- |
| `Super` + `C` | Close the focused window. |
| `Super` + `F` | Toggle maximized fullscreen. |
| `Super` + `V` | Toggle floating mode for the focused window. |
| `Super` + `P` | Toggle pseudo-tiling mode. |
| `Super` + `J` | Toggle the split direction (dwindle layout). |
| `Super` + `← / → / ↑ / ↓` | Move focus to the window in that direction. |
| `Super` + `1`–`9`, `0` | Switch to workspaces 1–10 (`0` selects workspace 10). |
| `Super` + `Shift` + `1`–`9`, `0` | Move the focused window to workspaces 1–10. |
| `Super` + `S` | Toggle the `magic` special workspace. |
| `Super` + `Shift` + `S` | Move the focused window to the `magic` special workspace. |
| `Super` + `Mouse Left` (drag) | Move the focused window. |
| `Super` + `Mouse Right` (drag) | Resize the focused window. |
| `Super` + `Mouse Wheel` | Cycle through existing workspaces. |

#### Screenshots, audio and display

| Shortcut | Action |
| --- | --- |
| `Super` + `Backspace` | Open Noctalia's region screenshot tool. |
| `Super` + `Shift` + `Backspace` | Launch GPU Screen Recorder (Flatpak). |
| `Volume Up / Down` | Raise or lower output volume. |
| `Volume Mute` | Toggle output mute. |
| `Mic Mute` | Toggle microphone mute. |
| `Brightness Up / Down` | Adjust display brightness. |
| `Media Play/Pause`, `Next`, `Previous` | Control media playback through `playerctl`. |

### Niri

#### Launching and session controls

| Shortcut | Action |
| --- | --- |
| `Mod` + `Space` | Open the Noctalia application launcher. |
| `Alt` + `Tab` | Toggle the Niri overview. |
| `Mod` + `X` | Open the Noctalia session panel. |
| `Mod` + `L` | Lock the session through Noctalia. |
| `Mod` + `Q` | Open Kitty terminal. |
| `Mod` + `E` | Open Nautilus file manager. |
| `Alt` + `L` | Launch Ladybird browser. |
| `Alt` + `B`/`L`/`F` | Launch Browser. |
| `Alt` + `V` | Launch Zed editor. |
| `Mod` + `D` | Launch Vesktop. |
| `Mod` + `Backspace` | Toggle the Noctalia clipboard panel. |
| `Mod` + `Shift` + `/` | Show Niri's hotkey overlay. |

#### Window and workspace management

| Shortcut | Action |
| --- | --- |
| `Mod` + `C` | Close the focused window. |
| `Mod` + `Ctrl` + `← / →` | Move the focused column left or right. |
| `Mod` + `Ctrl` + `↑ / ↓` | Move the focused window up or down within its column. |
| `Mod` + `Ctrl` + `H / J / K / L` | Alternative column/window movement keys. |
| `Mod` + `Home / End` | Focus the first/last column. |
| `Mod` + `Page Up / Page Down` | Focus the previous/next workspace. |
| `Mod` + `Wheel Up / Down` | Focus the column to the left/right. |
| `Mod` + `Shift` + `Wheel Up / Down` | Focus the previous/next workspace. |
| `Mod` + `Shift` + `← / → / ↑ / ↓` | Focus the monitor in that direction. |
| `Mod` + `1`–`9` | Focus workspace 1–9. |
| `Mod` + `Ctrl` + `1`–`9` | Move the focused column to workspace 1–9. |
| `Mod` + `F` | Maximize the focused column. |
| `Mod` + `Shift` + `F` | Toggle fullscreen for the focused window. |
| `Mod` + `V` | Toggle floating mode. |
| `Mod` + `Shift` + `V` | Switch focus between floating and tiling windows. |
| `Mod` + `M` | Maximize the focused window to the screen edges. |
| `Mod` + `Return` | Center the focused column. |
| `Mod` + `R` | Cycle through preset column widths. |
| `Mod` + `Shift` + `E` | Quit Niri (with its confirmation prompt). |

#### Screenshots, audio and display

| Shortcut | Action |
| --- | --- |
| `Print` | Take a screenshot. |
| `Ctrl` + `Print` | Screenshot the full screen. |
| `Shift` + `Print` | Screenshot the focused window. |
| `Volume Up / Down` | Adjust volume through Noctalia. |
| `Volume Mute` | Toggle output mute through Noctalia. |
| `Mic Mute` | Toggle microphone mute through Noctalia. |
| `Brightness Up / Down` | Adjust display brightness through Noctalia. |
| `Media Play/Pause`, `Next`, `Previous` | Control media playback through Noctalia. |

> **Note:** Application shortcuts depend on the corresponding programs being installed. The Hyprland media shortcuts use `playerctl` and `wpctl`; Niri routes media, volume, microphone, and brightness actions through Noctalia. 

### Firewall changes

The installer installs and enables UFW, sets the default incoming policy to deny and outgoing policy to allow, then allows SSH and KDE Connect.

### Package and cleanup scripts

- `bin/pkg-list.txt` is the main Pacman package manifest.
- `bin/pkg-install` installs that manifest and handles additional repository/AUR and Flatpak packages.
- `bin/sysupdate` updates Pacman and Flatpak packages and performs cleanup, including orphan-package removal and cache/temporary-file cleanup. Read the script before running it because cleanup operations can remove local data.

## Installation

### Requirements

- An Arch Linux or Arch-based system using `pacman`.
- `git` &  `sudo` access.
- A working user account. **Run the installer as your normal user, not as root.** It obtains `sudo` privileges internally and exits if launched as root.

### 1. Clone the repository

```bash
git clone https://github.com/02bjk/archdots.git
cd archdots
./archdots-install.sh
```

The package manifest includes `nvidia-open`, so check that the listed packages are appropriate for your hardware and distribution. Edit `bin/pkg-list.txt` to remove or add packages as needed.


## Repository layout

```text
archdots/
├── assests/
├── Anya-cursors/
├── bash/
├── bin/
│   ├── pkg-install
│   ├── pkg-list.txt
│   └── sysupdate
├── conf/
│   ├── fastfetch/
│   ├── kitty/
│   └── nvim/
├── hyprland/
│   ├── hypr/
│   └── noctalia/
├── niri/
│   ├── niri/
│   └── noctalia/
├── archdots-install.sh
└── README.md 
```
