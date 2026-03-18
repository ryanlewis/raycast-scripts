#!/bin/bash
# Save as: display-mirror.sh

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Display Mirror
# @raycast.mode compact
# @raycast.packageName Display Management

# Optional parameters:
# @raycast.icon 🖥️
# @raycast.keyword dmir

# Documentation:
# @raycast.description Mirror all displays
# @raycast.author Ryan Lewis
# @raycast.authorURL https://github.com/ryanlewis/raycast-scripts

# Ensure Homebrew bin is in PATH
export PATH="/opt/homebrew/bin:$PATH"

# Display IDs
MACBOOK_ID="37D8832A-2D66-02CA-B9F7-8F30A301B230"
EXTERNAL_32_INCH="E535D30F-6E27-4037-8652-1D46EC7FF5A0"
EXTERNAL_31_INCH="5AE8D015-35CF-4946-B5DC-BC1A25349DF1"

if ! command -v displayplacer &> /dev/null; then
    echo "❌ displayplacer not installed"
    exit 1
fi

echo "🔄 Mirror mode..."

# Check if MacBook display is connected
MACBOOK_CONNECTED=$(displayplacer list | grep -c "$MACBOOK_ID")

if [ "$MACBOOK_CONNECTED" -gt 0 ]; then
    OUTPUT=$(displayplacer "id:${MACBOOK_ID}+${EXTERNAL_31_INCH}+${EXTERNAL_32_INCH} res:1728x1117 hz:60 color_depth:8 scaling:on origin:(0,0) degree:0" 2>&1)
else
    OUTPUT=$(displayplacer "id:${EXTERNAL_31_INCH}+${EXTERNAL_32_INCH} res:3840x2160 hz:60 color_depth:8 scaling:off origin:(0,0) degree:0" 2>&1)
fi

if [ $? -eq 0 ]; then
    echo "✅ Mirrored"
else
    echo "❌ Failed: $OUTPUT"
    exit 1
fi
