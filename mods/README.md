# Mods Directory

This directory contains the configuration files for customizing macOS keyboard shortcuts.

## Files

| File | Description |
|------|-------------|
| `karabiner.json` | Karabiner-Elements configuration - main keyboard remapping rules |
| `raycast.plist` | Raycast preferences export - contains hotkey and app settings |
| `Brewfile` | Homebrew package list for CLI tools and GUI apps |

## Applying These Configurations

### Automatic Installation

Run the installer script from the parent directory:

```bash
cd /Users/chanvutb/Downloads/report
./install-keymap.sh
```

This will:
1. Install Homebrew (if not present)
2. Install Karabiner-Elements
3. Install Raycast
4. Apply all configurations
5. Install additional tools from Brewfile

### Manual Installation

#### Karabiner-Elements

1. Install Karabiner-Elements:
   ```bash
   brew install --cask karabiner-elements
   # Or download from: https://karabiner-elements.pqrs.org/
   ```

2. Copy the configuration:
   ```bash
   mkdir -p ~/.config/karabiner
   cp karabiner.json ~/.config/karabiner/
   ```

3. Restart Karabiner-Elements

#### Raycast

1. Install Raycast from https://www.raycast.com/

2. Import preferences:
   ```bash
   defaults import com.raycast.macos raycast.plist
   ```

3. Restart Raycast

#### Homebrew Packages

```bash
brew bundle --file=Brewfile
```

## Configuration Summary

### Karabiner Modifications

- **Fn <-> Control swap**: Bidirectional swap for better ergonomics
- **Language switch**: `Cmd+Shift` or `Option+Space` → `Ctrl+Space`
- **Windows-style shortcuts**: Ctrl+C/V/X/A/Z/Y/F/S work outside terminals
- **Navigation**: `Fn+Left/Right` for line start/end
- **Function keys**: F5/F6 control keyboard brightness

### Raycast

- Global hotkey: `Cmd+Space`

See `../keymap.md` for complete documentation.

## Backup

Original configurations are automatically backed up during installation:
- Karabiner: `~/.config/karabiner/automatic_backups/`
