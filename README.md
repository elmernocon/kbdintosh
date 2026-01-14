# kbdintosh

Hackintosh for your keyboard – bring macOS shortcuts to Windows.

## Prerequisites

- A macOS keyboard
- [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys)
- [AutoHotkey v2](https://www.autohotkey.com/docs/v2)

## Setup

### Configure PowerToys Keyboard Manager

Open PowerToys → Keyboard Manager → Remap keys:

**Note:** PowerToys labels keys by what they send to Windows, not their physical label on your macOS keyboard. Keys are shown in the format `Key (Position)`.

| Physical Key on Mac Keyboard | Appears in PowerToys as | Remap to     |
|------------------------------|------------------------ |--------------|
| Left Cmd                     | Win (Left)              | Ctrl (Left)  |
| Right Cmd                    | Win (Right)             | Ctrl (Right) |
| Left Opt                     | Alt (Left)              | Win (Left)   |
| Right Opt                    | Alt (Right)             | Win (Right)  |
| Left Ctrl                    | Ctrl (Left)             | Alt (Left)   |
| Right Ctrl                   | Ctrl (Right)            | Alt (Right)  |

So in PowerToys, you'll be mapping:

- **Win (Left)** → **Ctrl (Left)**
- **Win (Right)** → **Ctrl (Right)**
- **Alt (Left)** → **Win (Left)**
- **Alt (Right)** → **Win (Right)**
- **Ctrl (Left)** → **Alt (Left)**
- **Ctrl (Right)** → **Alt (Right)**

### Run the AutoHotkey Script

1. Save the [kbdintosh.ahk](kbdintosh.ahk) to your `Documents/AutoHotkey` folder.
2. Double-click `kbdintosh.ahk` to run it.
3. (Optional) Add to Startup folder for automatic launch:

    - Press `Win+R`, type `shell:startup`, and press Enter
    - Right-click `kbdintosh.ahk` → **Show more options** → **Send to** → **Desktop (create shortcut)**
    - Cut the shortcut (Ctrl+X) and paste it in the Startup folder (Ctrl+V)

## What This Gives You

### Basic Editing (works automatically via PowerToys)

- **Cmd+C/V/X/Z**: Copy, paste, cut, and undo
- **Cmd+A/S/F**: Select all, save, and find

### Application & Window Management

- **Cmd+Q**: Quit application
- **Cmd+Tab**: Switch between applications
- **Opt+Tab**: Switch between tabs within an application

### Cursor & Selection Movement

- **Cmd+Arrow Keys**: Navigate to beginning/end of lines and documents
- **Cmd+Shift+Arrow Keys**: Select to beginning/end of lines and documents
- **Opt+Arrow Keys**: Jump by word
- **Opt+Shift+Arrow Keys**: Select by word

### Terminal Support

- **Ctrl+C**: Break/Interrupt (requires Ctrl→Alt remapping)
- **Ctrl+D**: EOF signal (requires Ctrl→Alt remapping)

### Optional Shortcuts
See the commented-out section at the end of the script for additional shortcuts like:

- Cmd+W (close window/tab)
- Cmd+M/H (minimize window)
- Cmd+Delete (delete to line start)
- Opt+Delete (delete word backward)
