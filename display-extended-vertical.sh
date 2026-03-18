#!/bin/bash
# Save as: display-extended-vertical.sh

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Display Extended Vertical
# @raycast.mode compact
# @raycast.packageName Display Management

# Optional parameters:
# @raycast.icon 🖥️
# @raycast.keyword dexv

# Documentation:
# @raycast.description Set displays to extended mode with 32" vertical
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

echo "🖥️ Extended + vertical..."

# Check if MacBook display is connected
MACBOOK_CONNECTED=$(displayplacer list | grep -c "$MACBOOK_ID")

if [ "$MACBOOK_CONNECTED" -gt 0 ]; then
    # MacBook lid open - Layout: MacBook | 31" | 32" (vertical)
    OUTPUT=$(displayplacer \
        "id:${MACBOOK_ID} res:1728x1117 hz:120 color_depth:8 scaling:on origin:(0,0) degree:0" \
        "id:${EXTERNAL_31_INCH} res:3840x2160 hz:144 color_depth:8 scaling:off origin:(1728,0) degree:0" \
        "id:${EXTERNAL_32_INCH} res:3840x2160 hz:60 color_depth:8 scaling:off origin:(5568,-500) degree:270" 2>&1)
else
    # MacBook lid closed - Layout: 31" | 32" (vertical)
    OUTPUT=$(displayplacer \
        "id:${EXTERNAL_31_INCH} res:3840x2160 hz:144 color_depth:8 scaling:off origin:(0,0) degree:0" \
        "id:${EXTERNAL_32_INCH} res:3840x2160 hz:60 color_depth:8 scaling:off origin:(3840,-500) degree:270" 2>&1)
fi

if [ $? -eq 0 ]; then
    echo "✅ Extended (vertical)"
else
    echo "❌ Failed: $OUTPUT"
    exit 1
fi
