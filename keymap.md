# macOS Keyboard Shortcuts & Keymap Configuration

Last updated: 2026-01-20

## Overview

This document lists all keyboard shortcuts and keybinding modifications on this MacBook.

**Primary Tool:** [Karabiner-Elements](https://karabiner-elements.pqrs.org/)
- Config location: `~/.config/karabiner/karabiner.json`

---

## 1. Global Modifier Swaps (Karabiner)

### Fn <-> Control Swap
| Original Key | Remapped To |
|--------------|-------------|
| `Fn`         | `Left Control` |
| `Left Control` | `Fn` |

**Note:** This is a bidirectional swap. The physical Fn key acts as Control, and the physical Control key acts as Fn.

---

## 2. Language Switch Shortcuts

Multiple shortcuts are configured to trigger macOS language switching (Control+Space):

| Shortcut | Status | Description |
|----------|--------|-------------|
| `Left Command` + `Left Shift` | Enabled | Primary language switch |
| `Left Option` + `Spacebar` | Enabled | Alternative language switch |
| `Command` + `Spacebar` | **Disabled** | Originally configured, now disabled |

**Actual Behavior:** Pressing any enabled shortcut sends `Control + Space`

---

## 3. Windows-Style Shortcuts (Non-Terminal Apps)

The following Control-key combinations are remapped to Command-key equivalents:

| Original | Remapped To | Excluded Apps |
|----------|-------------|---------------|
| `Ctrl+C` | `Cmd+C` (Copy) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+V` | `Cmd+V` (Paste) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+X` | `Cmd+X` (Cut) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+A` | `Cmd+A` (Select All) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+Z` | `Cmd+Z` (Undo) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+Y` | `Cmd+Shift+Z` (Redo) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+F` | `Cmd+F` (Find) | Terminal, iTerm2, VSCode, Rider |
| `Ctrl+S` | `Cmd+S` (Save) | Terminal, iTerm2, VSCode, Rider |

**Excluded Applications (bundle IDs):**
- `com.apple.Terminal`
- `com.googlecode.iterm2`
- `com.microsoft.VSCode`
- `com.jetbrains.rider`

---

## 4. Navigation Shortcuts (Non-Terminal Apps)

| Shortcut | Action | Excluded Apps |
|----------|--------|---------------|
| `Fn + Left Arrow` | `Cmd + Left` (Start of Line) | Terminal, iTerm2, VSCode, Rider |
| `Fn + Right Arrow` | `Cmd + Right` (End of Line) | Terminal, iTerm2, VSCode, Rider |

---

## 5. Function Key Remaps

| Key | Action |
|-----|--------|
| `F5` | Decrease keyboard brightness |
| `F6` | Increase keyboard brightness |

---

## 6. Third-Party App Shortcuts

### Raycast
| Shortcut | Action |
|----------|--------|
| `Cmd + Space` | Open Raycast (Global Hotkey) |

---

## 7. macOS System Shortcuts (Active)

From `com.apple.symbolichotkeys`:

| ID | Description | Status |
|----|-------------|--------|
| 60 | Move focus to next window | Enabled (`Cmd + `` ` ``) |
| 61 | Move focus to next window (reverse) | Enabled (`Cmd + Shift + `` ` ``) |
| 79 | Move focus to the window drawer | Enabled |
| 80 | Move focus to active panel | Enabled |
| 81 | Move focus to the toolbar | Enabled |
| 82 | Move focus to the utility window | Enabled |

---

## Configuration Files

- **Karabiner:** `~/.config/karabiner/karabiner.json`
- **Karabiner backups:** `~/.config/karabiner/automatic_backups/`

---

## Tools Used

1. **Karabiner-Elements** - Main key remapping tool
2. **Raycast** - Launcher and productivity tool (hotkey: Cmd+Space)

---

## Summary of Philosophy

This configuration provides a **Windows-like experience** on macOS by:
- Swapping Fn and Control for better modifier key positioning
- Mapping standard Windows shortcuts (Ctrl+C/V/X/A/Z/Y/F/S) to Mac equivalents
- Preserving terminal/IDE native behavior for developers
- Multiple language switch options for multilingual use
