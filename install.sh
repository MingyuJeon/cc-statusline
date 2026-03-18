#!/usr/bin/env bash
set -euo pipefail

# Claude Code Status Line — Installer
# https://github.com/manacode/claude-statusline

SCRIPT_NAME="statusline-command.sh"
INSTALL_DIR="$HOME/.claude"
SETTINGS_FILE="$INSTALL_DIR/settings.json"
SCRIPT_URL="https://raw.githubusercontent.com/MingyuJeon/cc-statusline/main/statusline-command.sh"

echo "🚀 Claude Code Status Line Installer"
echo ""

# --- Check dependencies ---
check_dep() {
  if ! command -v "$1" &>/dev/null; then
    echo "❌ $1 is required but not installed."
    echo "   $2"
    exit 1
  fi
}

check_dep "jq" "Install: brew install jq (macOS) or apt install jq (Linux)"
check_dep "node" "Install Node.js: https://nodejs.org"
check_dep "npm" "Install Node.js: https://nodejs.org"

# --- Install ccusage globally if not present ---
if ! command -v ccusage &>/dev/null; then
  echo "📦 Installing ccusage globally..."
  npm install -g ccusage
  echo "✅ ccusage installed"
else
  echo "✅ ccusage already installed"
fi

# --- Download statusline script ---
echo "📥 Downloading statusline script..."
if command -v curl &>/dev/null; then
  curl -fsSL "$SCRIPT_URL" -o "$INSTALL_DIR/$SCRIPT_NAME"
elif command -v wget &>/dev/null; then
  wget -qO "$INSTALL_DIR/$SCRIPT_NAME" "$SCRIPT_URL"
else
  echo "❌ curl or wget is required"
  exit 1
fi
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"
echo "✅ Script installed to $INSTALL_DIR/$SCRIPT_NAME"

# --- Configure settings.json ---
if [[ ! -f "$SETTINGS_FILE" ]]; then
  echo "{}" > "$SETTINGS_FILE"
fi

# Check if statusLine already configured
if jq -e '.statusLine' "$SETTINGS_FILE" &>/dev/null; then
  echo "⚠️  statusLine already configured in settings.json"
  read -p "   Overwrite? (y/N): " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "⏭  Skipped settings.json update"
    echo ""
    echo "✅ Done! Restart Claude Code to see the status line."
    exit 0
  fi
fi

# Add statusLine config
jq --arg cmd "$INSTALL_DIR/$SCRIPT_NAME" \
  '.statusLine = {"type": "command", "command": $cmd}' \
  "$SETTINGS_FILE" > "$SETTINGS_FILE.tmp" && mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"

echo "✅ settings.json updated"
echo ""
echo "✅ Done! Restart Claude Code to see the status line."
echo ""
echo "📊 Bonus: Run 'ccusage monthly -b' to see your monthly usage breakdown."
