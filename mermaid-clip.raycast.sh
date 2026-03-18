#!/usr/bin/env bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Mermaid to Clipboard
# @raycast.mode silent
# @raycast.packageName Developer Utils

# Optional parameters:
# @raycast.icon 🧜‍♀️
# @raycast.description Render Mermaid diagram from clipboard to a PNG image and copy it back
# @raycast.argument1 { "type": "dropdown", "placeholder": "Size", "optional": true, "data": [{"title": "Medium (2x)", "value": "2"}, {"title": "Small (1x)", "value": "1"}, {"title": "Large (4x)", "value": "4"}] }
# @raycast.argument2 { "type": "dropdown", "placeholder": "Theme", "optional": true, "data": [{"title": "Default", "value": "default"}, {"title": "Dark", "value": "dark"}, {"title": "Forest", "value": "forest"}, {"title": "Neutral", "value": "neutral"}] }

# Dependencies:
# brew install mermaid-cli

if [ ! -x /opt/homebrew/bin/mmdc ]; then
    echo "mmdc not found. Install with: brew install mermaid-cli"
    exit 1
fi

scale="${1:-2}"
theme="${2:-default}"

tmpdir=$(mktemp -d /tmp/mermaid-clip.XXXXXXXX)
tmpfile="$tmpdir/diagram.png"
trap 'rm -rf "$tmpdir"' EXIT

if ! pbpaste | /opt/homebrew/bin/mmdc -i - -o "$tmpfile" -b transparent -s "$scale" -t "$theme" 2>/dev/null; then
    echo "Failed to render Mermaid diagram"
    exit 1
fi

osascript -e "set the clipboard to (read (POSIX file \"$tmpfile\") as «class PNGf»)"
echo "Mermaid diagram copied to clipboard as image (${theme}, ${scale}x)"
