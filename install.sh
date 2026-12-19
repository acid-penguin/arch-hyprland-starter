#!/usr/bin/env bash

set -euo pipefail

# Repository location
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Configuration paths
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backups/$(date +%Y%m%d-%H%M%S)"

# Prevent execution as root
if [[ "$EUID" -eq 0 ]]; then
    echo "Error: Do not run this installer as root."
    exit 1
fi

# Protect configuration and backup paths
for path in "$CONFIG_DIR" "$HOME/.config-backups"; do
    if [[ -L "$path" ]]; then
        echo "Error: $path is a symbolic link."
        echo "Installation stopped for safety."
        exit 1
    fi

    if [[ -e "$path" && ! -d "$path" ]]; then
        echo "Error: $path is not a directory."
        exit 1
    fi
done

# Verify operating system
if [[ ! -f /etc/arch-release ]]; then
    echo "Error: This installer requires Arch Linux."
    exit 1
fi


echo "=========================================="
echo "       Arch Hyprland Starter Pack"
echo "=========================================="
echo
echo "This installer will install packages and"
echo "configure your Hyprland desktop."
echo
echo "Existing configurations will be backed up."
echo


# Verify package list exists
if [[ ! -f "$SCRIPT_DIR/packages.txt" ]]; then
    echo "Error: packages.txt not found."
    exit 1
fi

# Load packages into an array
mapfile -t PACKAGES < <(
    grep -Ev '^[[:space:]]*(#|$)' "$SCRIPT_DIR/packages.txt"
)

# Verify package list is not empty
if [[ "${#PACKAGES[@]}" -eq 0 ]]; then
    echo "Error: Package list is empty."
    exit 1
fi

# Configuration files and directories
CONFIGS=(
    hypr
    waybar
    kitty
    rofi
    nvim
    fastfetch
    starship.toml
)

# Verify source configurations
for config in "${CONFIGS[@]}"; do
    if [[ ! -e "$SCRIPT_DIR/dotfiles/$config" ]]; then
        echo "Error: Missing configuration: $config"
        exit 1
    fi
done

# Display packages
echo "Required packages: ${#PACKAGES[@]}"
printf '  - %s\n' "${PACKAGES[@]}"
echo

echo "Package installation includes a full system upgrade."
echo "Existing system packages may also be updated."
echo

# Request confirmation
read -rp "Continue with installation? [y/N]: " CONFIRM

case "$CONFIRM" in
    y|Y|yes|YES)
        echo "Installing packages..."
        sudo pacman -Syu --needed "${PACKAGES[@]}"
        ;;
    *)
        echo "Installation cancelled."
        exit 0
        ;;
esac

# Create backup directory
mkdir -p -m 700 "$HOME/.config-backups"
mkdir -m 700 "$BACKUP_DIR"

echo
echo "Backing up existing configurations..."

for config in "${CONFIGS[@]}"; do
    SOURCE="$CONFIG_DIR/$config"

    if [[ -e "$SOURCE" || -L "$SOURCE" ]]; then
        cp -a -- "$SOURCE" "$BACKUP_DIR/"
        echo "[BACKED UP] $config"
    else
        echo "[SKIPPED] $config (not found)"
    fi
done

# Back up Bash configuration
if [[ -e "$HOME/.bashrc" || -L "$HOME/.bashrc" ]]; then
    cp -a -- "$HOME/.bashrc" "$BACKUP_DIR/"
    echo "[BACKED UP] .bashrc"
fi

echo
echo "Backup completed: $BACKUP_DIR"

# Create configuration directory
mkdir -p "$CONFIG_DIR"

echo
echo "Installing configurations..."

# Preserve original configurations separately
mkdir "$BACKUP_DIR/originals"

for config in "${CONFIGS[@]}"; do
    SOURCE="$SCRIPT_DIR/dotfiles/$config"
    TARGET="$CONFIG_DIR/$config"

    # Move existing configuration out of the way
    if [[ -e "$TARGET" || -L "$TARGET" ]]; then
        mv -- "$TARGET" "$BACKUP_DIR/originals/"
    fi

    # Install new configuration
    if cp -a -- "$SOURCE" "$TARGET"; then
        echo "[INSTALLED] $config"
    else
        echo "Error: Failed to install $config"
        echo "Original configurations: $BACKUP_DIR"
        exit 1
    fi
done

# Create screenshot directory
mkdir -p "$HOME/Screenshots"

echo "[CREATED] Screenshots directory"

# Initialise Starship for Bash
BASHRC="$HOME/.bashrc"

echo
echo "Configuring Starship..."

if [[ -L "$BASHRC" ]]; then
    echo "[SKIPPED] .bashrc is a symbolic link."
    echo "Please initialise Starship manually."

elif [[ -f "$BASHRC" ]] && grep -Eq \
    '^[[:space:]]*eval.*starship init bash' "$BASHRC"; then

    echo "[SKIPPED] Starship already configured."

else
    printf '\n# Starship prompt\n%s\n' \
        'eval "$(starship init bash)"' >> "$BASHRC"

    echo "[CONFIGURED] Starship"
fi


# Installation completed
echo
echo "=========================================="
echo "       Installation complete!"
echo "=========================================="
echo
echo "Configuration backups:"
echo "$BACKUP_DIR"
echo
echo "Start Hyprland from your TTY:"
echo "  start-hyprland"
echo
echo "Useful shortcuts:"
echo "  SUPER + T     Terminal"
echo "  SUPER + B     Browser"
echo "  SUPER + Q     Close window"
echo "  SUPER + SPACE File browser"
echo
echo "Welcome to the penguin army!"
