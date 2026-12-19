# 🐧 Arch Hyprland Starter Pack

![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=flat&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-00A4CC)
![License](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/Status-Early_Development-orange)

A lightweight, beginner-friendly Hyprland desktop configuration for Arch Linux.

Built for people who want to experience a functional, visually consistent Linux desktop without spending days configuring everything from scratch.

**Keep it simple. Make it yours. Enjoy Linux.**


## Desktop preview

![Hyprland desktop](screenshots/desktop.png)


### Terminal

![Kitty and Starship](screenshots/terminal.png)


### System information

![Fastfetch](screenshots/fastfetch.png)


### Development environment

![Neovim](screenshots/editor.png)

*Screenshots show a customised desktop. The included Kitty theme is Catppuccin Mocha.*


## Features

- Modular Hyprland Lua configuration
- Waybar status bar
- Kitty terminal with Catppuccin Mocha
- Rofi launcher, file browser and emoji picker
- Starship shell prompt
- Fastfetch with a custom penguin logo
- Neovim with plugin management and language server support
- Catppuccin colour palettes
- PipeWire audio
- Firefox browser
- Automatic configuration backups
- Custom penguin wallpaper
- Interactive Bash installer


## Project philosophy

This project aims to provide a starting point rather than a heavily customised distribution.

- Keep configurations readable and accessible.
- Use official Arch Linux repositories.
- Avoid unnecessary dependencies.
- Make installation transparent.
- Preserve existing user configurations.
- Encourage learning and personal customisation.


## Requirements

- An existing Arch Linux installation
- A regular user account with sudo privileges
- Working internet connection
- Appropriate graphics drivers
- Bash shell
- Git

This project does not install Arch Linux, partition disks or configure a bootloader.


## Installation

Clone the repository and run the installer:

```bash
git clone https://github.com/acid-penguin/arch-hyprland-starter.git
cd arch-hyprland-starter
chmod +x install.sh
./install.sh
```

Review the package list and confirm the installation when prompted.

**Do not run the installer as root.**

The installer performs a full system upgrade using Pacman, installs the required packages, backs up existing configurations and deploys the included dotfiles.

Once installation is complete, start Hyprland from your TTY:

```bash
start-hyprland
```


## Essential keybindings

| Shortcut | Action |
|---|---|
| SUPER + T | Open terminal |
| SUPER + B | Open browser |
| SUPER + Q | Close active window |
| SUPER + SPACE | Open file browser |
| SUPER + R | Application launcher |
| SUPER + L | Lock screen |
| SUPER + E | Emoji picker |

SUPER is usually the Windows key on your keyboard.

Screenshots are saved in `~/Screenshots`.

Additional keybindings can be found in `dotfiles/hypr/lua/keybindings.lua`.


## Configuration

| Component | Configuration location |
|---|---|
| Hyprland | `~/.config/hypr/` |
| Waybar | `~/.config/waybar/` |
| Kitty | `~/.config/kitty/` |
| Rofi | `~/.config/rofi/` |
| Neovim | `~/.config/nvim/` |
| Fastfetch | `~/.config/fastfetch/` |
| Starship | `~/.config/starship.toml` |

The default keyboard layout is British English (`gb`). This can be changed in:

```text
~/.config/hypr/lua/keyboardandmouse.lua
```

The monitor configuration uses automatic detection rather than hardware-specific output names.

Feel free to experiment with the configuration files and make the desktop your own.


## Repository structure

```text
arch-hyprland-starter/
├── dotfiles/
│   ├── fastfetch/
│   ├── hypr/
│   ├── kitty/
│   ├── nvim/
│   ├── rofi/
│   ├── waybar/
│   └── starship.toml
├── licenses/
├── screenshots/
├── .gitignore
├── install.sh
├── packages.txt
├── LICENSE
├── README.md
└── THIRD_PARTY_NOTICES.md
```


## Installer safety

The installer includes:

- Root execution prevention
- Arch Linux verification
- Package and configuration validation
- Installation confirmation
- Timestamped configuration backups
- Private backup directories
- Symbolic link protection
- Starship initialisation duplication prevention
- Failure detection


## Backups and recovery

Existing configurations are backed up before replacement.

Backups are stored in timestamped directories:

```text
~/.config-backups/YYYYMMDD-HHMMSS/
```

Original configuration entries are also preserved in the `originals/` subdirectory when moved out of the way.

If installation fails during configuration deployment, the original configurations remain available for manual recovery.

Automatic rollback is not currently implemented. Configuration backups do not reverse system package upgrades.

The installer refuses to proceed if the main configuration or backup directory is a symbolic link.


## Optional components

Additional packages may be required depending on your hardware and workflow, including desktop portals for screen sharing and certain application integrations.

Neovim may download plugins and language parsers when launched for the first time.


## Testing

### Installer validation

The installer has been tested in isolated environments for:

- Bash syntax validation
- Installation cancellation
- Package list parsing
- Configuration deployment
- Backup preservation
- File integrity
- Repeated installations
- Symbolic link handling
- Starship duplication prevention
- Package installation failures
- Configuration deployment failures

These tests simulated package installation without executing privileged commands.


### Clean installation test

A successful installation was completed on a fresh Arch Linux virtual machine using VMware Fusion on an Intel-based Mac.

| Component | Result |
|---|---|
| Package installation | Passed |
| Configuration deployment | Passed |
| Hyprland | Passed with graphics workaround |
| Kitty | Passed with software rendering |
| Starship | Passed |
| Fastfetch and custom logo | Passed |
| Neovim startup and highlighting | Passed |
| Waybar | Functional with minor icon issue |
| Hyprpaper | Rendering failure under VMware |


### Known limitations

VMware Fusion testing encountered graphics compatibility issues involving EGL and Wayland buffer handling.

The following adjustments were required in the virtual machine:

- Enable 3D graphics acceleration.
- Set monitor scaling to `1` instead of automatic scaling.
- Launch Hyprland using software rendering:

```bash
LIBGL_ALWAYS_SOFTWARE=1 start-hyprland
```

Hyprpaper continued to encounter rendering errors.

These adjustments were applied only to the test environment and are not included in the distributed configuration.

Full desktop validation, including all application shortcuts and native hardware compatibility, remains pending.


## Project status

This project is currently in early development.

Feedback, suggestions and contributions are welcome.


## Licence

Original code and documentation are released under the MIT License.

Copyright (c) 2026 Romano Prado.

See [LICENSE](LICENSE) for details.

Third-party material retains its respective copyright and licensing terms. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and the [licenses](licenses/) directory.


## Credits

This project would not be possible without the developers, maintainers and contributors behind Arch Linux, Hyprland, Catppuccin and the wider open-source community.


## Author

**Romano Prado**

Linux enthusiast with an interest in IT infrastructure, automation, programming and systems engineering.

---

**Welcome to the penguin army. 🐧**
