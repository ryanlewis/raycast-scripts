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
# @raycast.description Mirror all displays to MacBook
# @raycast.author Ryan Lewis
# @raycast.authorURL https://github.com/ryanlewis/raycast-scripts

# Display IDs
MACBOOK_ID="37D8832A-2D66-02CA-B9F7-8F30A301B230"
EXTERNAL_32_INCH="9911F25C-F0E4-40A2-949F-1B773D720015"
EXTERNAL_27_INCH="ABCE0917-52BA-4C88-B083-A79F13819B76"

if ! command -v displayplacer &> /dev/null; then
    echo "❌ displayplacer not installed"
    exit 1
fi

echo "🔄 Mirror mode..."

displayplacer "id:${MACBOOK_ID}+${EXTERNAL_27_INCH}+${EXTERNAL_32_INCH} res:1728x1117 hz:60 color_depth:8 scaling:on origin:(0,0) degree:0"

[ $? -eq 0 ] && echo "✅ Mirrored" || echo "❌ Failed"