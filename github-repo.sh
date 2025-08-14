#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title GitHub Repo
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🐙
# @raycast.argument1 { "type": "text", "placeholder": "owner/repo", "percentEncoded": false }
# @raycast.packageName GitHub

# Documentation:
# @raycast.description Open GitHub repo (fallback command for owner/repo pattern)
# @raycast.author Ryan Lewis
# @raycast.authorURL https://github.com/ryanlewis/raycast-scripts

# Fallback command - runs when no other command matches
# @raycast.fallback true

REPO="$1"

# Check if it looks like a GitHub repo
if [[ "$REPO" =~ ^[a-zA-Z0-9_-]+/[a-zA-Z0-9_.-]+$ ]]; then
    open "https://github.com/$REPO"
else
    # Not a repo format - let Raycast handle it normally
    exit 1
fi