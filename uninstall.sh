#!/usr/bin/env bash
set -euo pipefail

# Claude Code Status Line — Uninstaller

INSTALL_DIR="$HOME/.claude"
SETTINGS_FILE="$INSTALL_DIR/settings.json"
SCRIPT_NAME="statusline-command.sh"

echo "🗑  Claude Code Status Line Uninstaller"
echo ""

# Remove script
if [[ -f "$INSTALL_DIR/$SCRIPT_NAME" ]]; then
  rm "$INSTALL_DIR/$SCRIPT_NAME"
  echo "✅ Removed $INSTALL_DIR/$SCRIPT_NAME"
else
  echo "⏭  Script not found, skipping"
fi

# Remove statusLine from settings.json
if [[ -f "$SETTINGS_FILE" ]] && jq -e '.statusLine' "$SETTINGS_FILE" &>/dev/null; then
  jq 'del(.statusLine)' "$SETTINGS_FILE" > "$SETTINGS_FILE.tmp" && mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"
  echo "✅ Removed statusLine from settings.json"
else
  echo "⏭  No statusLine config found, skipping"
fi

# Clean up cache
rm -f /tmp/claude-version-cache.json

echo ""
echo "✅ Done! Restart Claude Code to apply changes."
