#!/usr/bin/env bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Mermaid to Clipboard
# @raycast.mode silent
# @raycast.packageName Developer Utils

# Optional parameters:
# @raycast.icon 🧜‍♀️
# @raycast.description Render Mermaid diagram from clipboard to a PNG image and copy it back

# Dependencies:
# brew install mermaid-cli

tmpdir=$(mktemp -d /tmp/mermaid-clip.XXXXXXXX)
tmpfile="$tmpdir/diagram.png"

if ! pbpaste | /opt/homebrew/bin/mmdc -i - -o "$tmpfile" -b transparent 2>/dev/null; then
    echo "Failed to render Mermaid diagram"
    rm -rf "$tmpdir"
    exit 1
fi

osascript -e "set the clipboard to (read (POSIX file \"$tmpfile\") as «class PNGf»)"
rm -rf "$tmpdir"
echo "Mermaid diagram copied to clipboard as image"
