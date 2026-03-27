# Raycast Scripts

A collection of useful Raycast scripts for macOS automation.

## Scripts Overview

### Developer Utils

- **Markdown to Rich Text** (`mdclip`) - Convert markdown on the clipboard to rich text (HTML) for pasting into Slack, Confluence, etc. Automatically converts markdown tables to indented lists for better Slack compatibility.
- **Mermaid to Clipboard** - Render a Mermaid diagram from the clipboard to a PNG image and copy it back. Available in two variants:
  - `mermaid-clip.raycast.sh` — with dropdown arguments for scale (1x/2x/4x) and theme (default/dark/forest/neutral)
  - `mermaid-clip.sh` — simple version with no arguments (2x, transparent background)

### System Scripts

- **Toggle Mouse Scroll Direction** - Switch between natural and traditional mouse scrolling
- **GitHub Repo** - Quick launcher for GitHub repositories (type `owner/repo` to open)

### Display Management Scripts

- **Display Extended** - Set displays to extended mode (horizontal layout)
- **Display Extended Vertical** - Set displays to extended mode with 27" monitor in vertical orientation
- **Display Mirror** - Mirror all displays to MacBook screen

## Prerequisites

### Markdown to Rich Text

Requires **cmark** (the CommonMark CLI):

```bash
pip install commonmark
```

### Mermaid to Clipboard

Requires **mermaid-cli**:

```bash
brew install mermaid-cli
```

### Display Management Scripts

The display management scripts require **displayplacer** to be installed.

#### Installing displayplacer via Homebrew

```bash
brew tap jakehilborn/jakehilborn
brew install displayplacer
```

## Configuration

### Display Management Setup

The display scripts need to be configured with your specific monitor IDs and desired positions. Here's how to set them up:

#### 1. Identify Your Displays

First, run displayplacer to get information about your connected displays:

```bash
displayplacer list
```

This will output something like:

```
Persistent screen id: 37D8832A-2D66-02CA-B9F7-8F30A301B230
Contextual screen id: 1124216237
Type: MacBook built in screen
Resolution: 1728x1117
Hertz: 120
Color Depth: 8
Scaling: on
Origin: (0,0) - main display
Rotation: 0

Persistent screen id: 9911F25C-F0E4-40A2-949F-1B773D720015
Contextual screen id: 1124217890
Type: External Display
Resolution: 3360x1890
Hertz: 60
Color Depth: 8
Scaling: on
Origin: (1728,0)
Rotation: 0

Persistent screen id: ABCE0917-52BA-4C88-B083-A79F13819B76
Contextual screen id: 1124218456
Type: External Display
Resolution: 2560x1440
Hertz: 100
Color Depth: 8
Scaling: off
Origin: (5088,450)
Rotation: 0
```

#### 2. Update Display IDs in Scripts

Copy the **Persistent screen id** values for each of your displays and update the scripts:

1. Open each display script (`display-extended.sh`, `display-extended-vertical.sh`, `display-mirror.sh`)
2. Replace the display ID variables at the top of each script:

```bash
# Display IDs
MACBOOK_ID="YOUR_MACBOOK_PERSISTENT_ID"
EXTERNAL_32_INCH="YOUR_32_INCH_MONITOR_PERSISTENT_ID"
EXTERNAL_27_INCH="YOUR_27_INCH_MONITOR_PERSISTENT_ID"
```

#### 3. Understanding Display Positioning

The `origin` parameter determines where each display appears in your virtual desktop:

- **origin:(0,0)** - Top-left corner, typically your primary display
- **origin:(1728,0)** - To the right of the primary display (x-offset = width of previous display)
- **origin:(5088,450)** - Further right and slightly down

**Tips for positioning:**

- X-coordinate: Horizontal position (0 = leftmost)
- Y-coordinate: Vertical position (0 = top, negative = above, positive = below)
- Calculate X by adding widths of displays to the left
- Use negative Y values to position displays higher

#### 4. Display Rotation

For vertical monitor orientation:

- **degree:0** - Normal landscape orientation
- **degree:90** - Rotated 90° clockwise (portrait, top to the right)
- **degree:180** - Upside down
- **degree:270** - Rotated 90° counter-clockwise (portrait, top to the left)

#### 5. Testing Your Configuration

After updating the display IDs, test your configuration:

```bash
# Test extended mode
./display-extended.sh

# Test vertical mode
./display-extended-vertical.sh

# Test mirror mode
./display-mirror.sh
```

If the arrangement isn't quite right, run `displayplacer list` again to see the current configuration and adjust the origin coordinates in your scripts.

#### 6. Fine-tuning Display Settings

You can adjust these parameters for each display:

- **res:** Resolution (e.g., `2560x1440`)
- **hz:** Refresh rate (e.g., `60`, `120`, `144`)
- **color_depth:** Color depth (typically `8` for standard)
- **scaling:** `on` for HiDPI/Retina scaling, `off` for native resolution

### Example Configuration Workflow

1. Connect all your displays
2. Arrange them manually in System Settings > Displays as desired
3. Run `displayplacer list` to capture the current configuration
4. Copy the persistent IDs and configuration values
5. Update the scripts with your values
6. Test each script to ensure it works correctly

## Installation

1. Clone or download these scripts to a local directory
2. Make scripts executable:
   ```bash
   chmod +x *.sh
   ```
3. Add the directory to Raycast:
   - Open Raycast Preferences (⌘,)
   - Go to Extensions
   - Click "Add Script Directory"
   - Select the folder containing these scripts

## Usage

Once installed, you can run any script by:

1. Opening Raycast (⌘Space by default)
2. Typing the script name or its keyword
3. Pressing Enter

### Keyboard Shortcuts

You can assign keyboard shortcuts to frequently used scripts:

1. Open Raycast Preferences
2. Go to Extensions > Script Commands
3. Find your script
4. Click "Record Hotkey" and press your desired key combination

## Troubleshooting

### Display Scripts Not Working

1. **"displayplacer not installed" error**
   - Install displayplacer using the Homebrew commands above

2. **Displays not switching correctly**
   - Verify display IDs haven't changed: `displayplacer list`
   - Check that all displays are connected and powered on
   - Try running the displayplacer command directly in Terminal to see detailed errors

3. **"Permission denied" error**
   - Make sure scripts are executable: `chmod +x *.sh`

### Mouse Scroll Direction

- Changes may require logging out and back in, or restarting certain applications
- The script attempts to activate settings immediately, but some apps may cache the setting

## Contributing

Feel free to submit issues or pull requests at [https://github.com/ryanlewis/raycast-scripts](https://github.com/ryanlewis/raycast-scripts)

## License

MIT License - See LICENSE file for details
