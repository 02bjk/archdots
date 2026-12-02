
#!/usr/bin/env bash
# Run as your NORMAL user (not with sudo): makepkg/paru refuse to run as root.
# sudo is called internally where needed.
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
    echo "Run this script as a normal user, not root/sudo." >&2
    exit 1
fi

sudo -v

# Refresh sudo's timestamp while the script runs (stops if the script dies).
(while sleep 60; do sudo -n -v || exit; kill -0 "$$" 2>/dev/null || exit; done) &
refresh_pid=$!

TEMPDIR=$(mktemp -d)

cleanup() {
    kill "$refresh_pid" 2>/dev/null || true
    wait "$refresh_pid" 2>/dev/null || true
    rm -rf "$TEMPDIR"
    sudo -k
}
trap cleanup EXIT

USER_HOME="$HOME"
LOG="$USER_HOME/.local/state/archdots-$(date +%Y%m%d).log"
SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
USER_HOME_CONFIG="$USER_HOME/.config"
USER_HOME_LOCAL="$USER_HOME/.local/bin"
PKG_PATH="$SCRIPT_DIR/bin/pkg-list.txt"
mkdir -p "$(dirname "$LOG")"

# ================== COLORS ==================
RED=$'\033[0;31m'
GREEN=$'\033[0;32m'
YELLOW=$'\033[1;33m'
NC=$'\033[0m'

# ================== CachyOS (generic x86-64 [cachyos] repo only) ==================
# Source: https://wiki.cachyos.org/features/optimized_repos
CACHY_KEY="F3B607488DB35A47"
CACHY_BASE="https://mirror.cachyos.org/repo/x86_64/cachyos"
CACHY_KEYRING="cachyos-keyring-20240331-1-any.pkg.tar.zst"
CACHY_MIRRORLIST="cachyos-mirrorlist-27-1-any.pkg.tar.zst"

#================= USER-Pref =================
userinp() {
    local answer

    while true; do
        read -r -n 1 -p "$1" answer
        printf '\n' >&2
        answer=${answer:-n}

        case "$answer" in
            [yY]) printf 'y\n'; return ;;
            [nN]) printf 'n\n'; return ;;
            *) printf '%s\n' "${RED}Invalid — please enter y or n.${NC}" >&2 ;;
        esac
    done
}

Cachyos_repo=$(userinp "Do you want to enable ${YELLOW}Cachyos repo${NC}? (y/N): ")
AUR=$(userinp "Do you want to enable ${YELLOW}AUR${NC}? (y/N): ")

#================= CachyOS repo =================
if [[ $Cachyos_repo == y ]]; then
    if grep -q '^\[cachyos\]' /etc/pacman.conf; then
        echo "Cachyos repo already enabled"
    else
        echo "Enabling Cachyos repo"
        if ! {
            sudo pacman-key --recv-keys "$CACHY_KEY" --keyserver keyserver.ubuntu.com &&
            sudo pacman-key --lsign-key "$CACHY_KEY" &&
            sudo pacman -U --noconfirm "$CACHY_BASE/$CACHY_KEYRING" "$CACHY_BASE/$CACHY_MIRRORLIST" &&
            sudo cp /etc/pacman.conf /etc/pacman.conf.bak &&
            sudo sed -i '/^\[core\]/i [cachyos]\nInclude = /etc/pacman.d/cachyos-mirrorlist\n' /etc/pacman.conf
        } >>"$LOG" 2>&1; then
            echo "${RED}Failed to enable Cachyos repo (see $LOG)${NC}" >&2
            exit 1
        fi
        echo "${GREEN}Cachyos repo enabled${NC}"
    fi
else
    echo "Not enabling Cachyos repo"
fi

# Sync + full upgrade once (never install on a stale db: partial upgrades break Arch)
echo "Syncing and upgrading system..."
sudo pacman -Syu --noconfirm

#================= AUR (paru) =================
if [[ $AUR == y ]]; then
    if command -v paru &>/dev/null; then
        echo "paru already installed"
    else
        echo "Enabling AUR"
        # paru-bin = prebuilt binary, avoids compiling paru with rust
        if ! {
            sudo pacman -S --needed --noconfirm base-devel git &&
            git clone --depth 1 https://aur.archlinux.org/paru-bin.git "$TEMPDIR/paru-bin" &&
            (cd "$TEMPDIR/paru-bin" && makepkg -si --noconfirm)
        } >>"$LOG" 2>&1; then
            echo "${RED}Failed to install paru (see $LOG)${NC}" >&2
            exit 1
        fi
        echo "${GREEN}AUR enabled with PARU${NC}"
    fi
else
    echo "Not enabling AUR"
fi

#==================Dotfiles install=============
cd "$SCRIPT_DIR" || { echo "${RED}Unable to change to $SCRIPT_DIR${NC}"; exit 1; }

sudo cp -r ./Anya-cursors /usr/share/icons/

hardln() {
    local src="$1" dst="$2" bak

    if [[ ! -e $src ]]; then
        echo "${RED}Missing source: $src (skipped)${NC}" >&2
        return 0
    fi

    mkdir -p "$(dirname "$dst")"

    if [[ -e $dst || -L $dst ]]; then
        # Already the same hard-linked file -> nothing to do
        [[ -f $src && $src -ef $dst ]] && return 0
        bak="$dst.bak.$(date +%s)"
        mv "$dst" "$bak"
        echo "${YELLOW}backed up old $dst to $bak${NC}"
    fi

    if [[ -d $src ]]; then
        cp -al "$src" "$dst"
    else
        ln "$src" "$dst"
    fi
}

printf "\nWhich window manager to install dotfiles for:\n  [1] niri\n  [2] hyprland\n"
while true; do
    read -r -n 1 -p "Choose [1/2]: " choice
    printf '\n'
    case "$choice" in
        1)
            hardln niri/niri     "$USER_HOME_CONFIG/niri"
            hardln niri/noctalia "$USER_HOME_CONFIG/noctalia"
            break ;;
        2)
            hardln hyprland/hypr     "$USER_HOME_CONFIG/hypr"
            hardln hyprland/noctalia "$USER_HOME_CONFIG/noctalia"
            break ;;
        *) echo "${RED}Invalid input, enter again${NC}" ;;
    esac
done

hardln conf/fastfetch "$USER_HOME_CONFIG/fastfetch"
hardln conf/nvim      "$USER_HOME_CONFIG/nvim"
hardln conf/kitty     "$USER_HOME_CONFIG/kitty"
hardln bin/sysupdate  "$USER_HOME_LOCAL/sysupdate"
hardln bash/.bashrc   "$USER_HOME/.bashrc"

#================Installing pkgs====================
source "$SCRIPT_DIR/bin/pkg-install"

#------------------------------------------------------
# Firewall: KDE Connect + SSH
#------------------------------------------------------
sudo pacman -S --needed --noconfirm ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 1714:1764/udp
sudo ufw allow 1714:1764/tcp
sudo systemctl enable --now ufw
sudo ufw --force enable
echo "${GREEN}Done. Status:${NC}"
sudo ufw status verbose
