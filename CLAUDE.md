# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a macOS keyboard configuration and automation setup that provides a Windows-like keyboard experience on macOS. The project uses Bash scripts, JSON configuration files, and macOS plist files to customize system behavior.

## Development Commands

### Installation and Setup
```bash
# Full automated installation (installs Homebrew, Karabiner, Raycast, and applies all configs)
./install-keymap.sh
```

### Manual Component Installation
```bash
# Install Karabiner-Elements manually
brew install --cask karabiner-elements

# Install Homebrew packages from Brewfile
brew bundle --file=mods/Brewfile

# Apply Karabiner config manually
mkdir -p ~/.config/karabiner
cp mods/karabiner.json ~/.config/karabiner/

# Apply Raycast preferences manually
defaults import com.raycast.macos mods/raycast.plist
```

### Configuration Locations
- **Karabiner config**: `~/.config/karabiner/karabiner.json`
- **Karabiner backups**: `~/.config/karabiner/automatic_backups/`
- **Source configs**: `mods/` directory

## Architecture

### Directory Structure
```
.
├── install-keymap.sh    # Main installer script with backup/rollback support
├── mods/                # Configuration files
│   ├── karabiner.json   # Karabiner-Elements key remapping rules
│   ├── raycast.plist    # Raycast application preferences
│   └── Brewfile         # Homebrew package definitions
└── keymap.md            # Complete documentation of all shortcuts
```

### Key Components

1. **install-keymap.sh**: Automated installer that:
   - Installs dependencies (Homebrew, Karabiner-Elements, Raycast)
   - Backs up existing configurations before applying changes
   - Applies all keyboard modifications
   - Supports both Apple Silicon and Intel Macs
   - Uses colorized output and confirmation prompts

2. **mods/karabiner.json**: Core keyboard remapping configuration defining:
   - Modifier key swaps (Fn ↔ Control)
   - Language switching shortcuts (Cmd+Shift, Option+Space → Ctrl+Space)
   - Windows-style shortcuts (Ctrl+C/V/X/A/Z/Y/F/S → Cmd equivalents)
   - Navigation shortcuts (Fn+Left/Right → Cmd+Left/Right)
   - Application-specific exclusions (Terminals, IDEs preserve native behavior)

3. **mods/raycast.plist**: Raycast launcher configuration (hotkey: Cmd+Space)

4. **mods/Brewfile**: Developer tools and CLI packages (Powerlevel10k, asitop, btop, cmake, ripgrep, zsh plugins)

### Design Philosophy

The configuration provides Windows-like muscle memory on macOS while preserving terminal/IDE native behavior:
- Control-key shortcuts work as expected outside development tools
- Terminals and IDEs (Terminal, iTerm2, VSCode, Rider) are excluded from remapping
- Multiple language switch options for multilingual users
- Fn/Control swap for better ergonomics

### Important Patterns

- **Backup strategy**: All existing configs are timestamped and backed up before modification
- **Application exclusion**: Bundle IDs in karabiner.json define which apps are excluded from key remapping
- **Bidirectional swaps**: Fn/Control swap works in both directions (physical Fn acts as Control, physical Control acts as Fn)
- **Karabiner complex modifications**: Rules use `manipulators` with `conditions` for app-specific behavior

## Documentation

- **keymap.md**: Authoritative reference for all keyboard shortcuts and their behaviors
- **mods/README.md**: Installation and configuration instructions
