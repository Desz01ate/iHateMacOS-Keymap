#!/bin/bash

#===============================================================================
# macOS Keymap Auto-Installer
#===============================================================================
# This script installs and configures:
#   - Homebrew (if not installed)
#   - Karabiner-Elements (keyboard customization)
#   - Raycast (launcher/productivity)
#   - Applies custom keyboard modifications
#
# Usage: ./install-keymap.sh
#===============================================================================

set -e  # Exit on error
set -u  # Exit on undefined variable

#===============================================================================
# Configuration
#===============================================================================
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODS_DIR="${SCRIPT_DIR}/mods"
KARABINER_CONFIG_DIR="${HOME}/.config/karabiner"
KARABINER_CONFIG_FILE="${KARABINER_CONFIG_DIR}/karabiner.json"
BACKUP_DIR="${KARABINER_CONFIG_DIR}/automatic_backups"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

#===============================================================================
# Utility Functions
#===============================================================================

print_header() {
    echo -e "\n${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}\n"
}

print_step() {
    echo -e "${GREEN}[+]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[i]${NC} $1"
}

print_error() {
    echo -e "${RED}[!]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

check_installed() {
    command -v "$1" &> /dev/null
}

#===============================================================================
# Installation Functions
#===============================================================================

install_homebrew() {
    print_header "Checking Homebrew"

    if check_installed brew; then
        print_success "Homebrew is already installed"
        brew update
    else
        print_step "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

        # Set up Homebrew for Apple Silicon or Intel
        if [[ -f "/opt/homebrew/bin/brew" ]]; then
            eval "$(/opt/homebrew/bin/brew shellenv)"
        elif [[ -f "/usr/local/bin/brew" ]]; then
            eval "$(/usr/local/bin/brew shellenv)"
        fi

        print_success "Homebrew installed successfully"
    fi
}

install_brew_packages() {
    print_header "Installing Homebrew Packages"

    if [[ -f "${MODS_DIR}/Brewfile" ]]; then
        print_step "Installing packages from Brewfile..."
        brew bundle --file="${MODS_DIR}/Brewfile"
        print_success "Homebrew packages installed"
    else
        print_info "No Brewfile found, skipping..."
    fi
}

install_karabiner() {
    print_header "Installing Karabiner-Elements"

    if [[ -d "/Applications/Karabiner-Elements.app" ]]; then
        print_info "Karabiner-Elements is already installed"
    else
        print_step "Downloading Karabiner-Elements..."

        local karabiner_url="https://github.com/pqrs-org/Karabiner-Elements/releases/download/v14.13.0/Karabiner-Elements-14.13.0.dmg"
        local dmg_path="/tmp/Karabiner-Elements.dmg"

        curl -L -o "$dmg_path" "$karabiner_url"

        print_step "Mounting DMG..."
        hdiutil attach "$dmg_path" -quiet -nobrowse

        print_step "Copying Karabiner-Elements to Applications..."
        cp -R "/Volumes/Karabiner-Elements-*/Karabiner-Elements.app" /Applications/

        print_step "Unmounting DMG..."
        hdiutil detach "/Volumes/Karabiner-Elements-*" -quiet

        rm "$dmg_path"
        print_success "Karabiner-Elements installed"
    fi
}

install_raycast() {
    print_header "Installing Raycast"

    if [[ -d "/Applications/Raycast.app" ]]; then
        print_info "Raycast is already installed"
    else
        print_step "Downloading Raycast..."

        local raycast_url="https://www.raycast.com/download/direct"
        local dmg_path="/tmp/Raycast.dmg"

        curl -L -o "$dmg_path" "$raycast_url"

        print_step "Mounting DMG..."
        hdiutil attach "$dmg_path" -quiet -nobrowse

        print_step "Copying Raycast to Applications..."
        cp -R "/Volumes/Raycast/Raycast.app" /Applications/

        print_step "Unmounting DMG..."
        hdiutil detach "/Volumes/Raycast" -quiet 2>/dev/null || true

        rm "$dmg_path"
        print_success "Raycast installed"
    fi
}

apply_karabiner_config() {
    print_header "Applying Karabiner Configuration"

    # Create backup directory
    mkdir -p "$BACKUP_DIR"

    # Backup existing config
    if [[ -f "$KARABINER_CONFIG_FILE" ]]; then
        local backup_file="${BACKUP_DIR}/karabiner_backup_$(date +%Y%m%d_%H%M%S).json"
        print_info "Backing up existing config to: $backup_file"
        cp "$KARABINER_CONFIG_FILE" "$backup_file"
    fi

    # Create karabiner config directory
    mkdir -p "$KARABINER_CONFIG_DIR"

    # Copy new configuration
    if [[ -f "${MODS_DIR}/karabiner.json" ]]; then
        print_step "Applying Karabiner configuration..."
        cp "${MODS_DIR}/karabiner.json" "$KARABINER_CONFIG_FILE"
        print_success "Karabiner configuration applied"

        # Restart Karabiner to load new config
        print_step "Restarting Karabiner-Elements..."
        killall Karabiner-Elements 2>/dev/null || true
        sleep 2
        open -a "Karabiner-Elements"
        print_success "Karabiner-Elements restarted"
    else
        print_error "Karabiner config not found at ${MODS_DIR}/karabiner.json"
    fi
}

apply_raycast_config() {
    print_header "Applying Raycast Configuration"

    if [[ -f "${MODS_DIR}/raycast.plist" ]]; then
        print_step "Applying Raycast configuration..."
        defaults import com.raycast.macos "${MODS_DIR}/raycast.plist"
        print_success "Raycast configuration applied"

        # Restart Raycast to load new config
        print_step "Restarting Raycast..."
        killall Raycast 2>/dev/null || true
        sleep 2
        open -a Raycast
        print_success "Raycast restarted"
    else
        print_info "No Raycast configuration found, skipping..."
    fi
}

#===============================================================================
# Main Installation
#===============================================================================

main() {
    print_header "macOS Keymap Auto-Installer"
    echo "This script will install and configure:"
    echo "  - Homebrew (if needed)"
    echo "  - Karabiner-Elements"
    echo "  - Raycast"
    echo "  - Custom keyboard shortcuts"
    echo ""
    read -p "Continue? [y/N] " -n 1 -r
    echo ""

    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_info "Installation cancelled"
        exit 0
    fi

    # Run installation steps
    install_homebrew
    install_karabiner
    install_raycast
    install_brew_packages
    apply_karabiner_config
    apply_raycast_config

    print_header "Installation Complete!"
    print_success "All keyboard modifications have been applied."
    echo ""
    echo "Summary of changes:"
    echo "  - Fn and Control keys swapped"
    echo "  - Language switch: Cmd+Shift or Option+Space"
    echo "  - Windows-style shortcuts: Ctrl+C/V/X/A/Z/Y/F/S"
    echo "  - Navigation: Fn+Left/Right for line start/end"
    echo "  - F5/F6: Keyboard brightness"
    echo "  - Raycast: Cmd+Space to open"
    echo ""
    print_info "You may need to log out and log back in for all changes to take effect."
    print_info "See keymap.md for full documentation of all shortcuts."
}

# Run main function
main "$@"
