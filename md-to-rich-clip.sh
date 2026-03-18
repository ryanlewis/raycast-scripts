#!/usr/bin/env bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Markdown to Rich Text
# @raycast.mode compact
# @raycast.packageName Developer Utils

# Optional parameters:
# @raycast.icon 📋
# @raycast.keyword mdclip
# @raycast.description Convert markdown on clipboard to rich text (HTML) for pasting into Slack etc.

# Dependencies:
# pip install commonmark (provides cmark)

export PATH="/opt/homebrew/bin:$PATH"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Check dependencies
if ! command -v cmark &>/dev/null; then
    echo "cmark not found — install with: pip install commonmark"
    exit 1
fi

# Read clipboard
md=$(pbpaste)
if [[ -z "$md" ]]; then
    echo "Clipboard is empty"
    exit 1
fi

tmpdir=$(mktemp -d /tmp/md-rich-clip.XXXXXXXX)
trap 'rm -rf "$tmpdir"' EXIT

# Preprocess: convert markdown tables to lists for Slack compatibility
echo "$md" | awk -f "$SCRIPT_DIR/scripts/table-to-list.awk" > "$tmpdir/processed.md"

# Convert to HTML
cmark "$tmpdir/processed.md" > "$tmpdir/output.html"

# Plain text fallback uses the processed markdown
cp "$tmpdir/processed.md" "$tmpdir/plain.txt"

# Set clipboard with both HTML and plain text
osascript "$SCRIPT_DIR/scripts/clipboard-html.applescript" \
    "$tmpdir/output.html" "$tmpdir/plain.txt" >/dev/null

echo "Rich text copied to clipboard"
