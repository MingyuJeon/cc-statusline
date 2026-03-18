# Claude Code Status Line

A rich status line for [Claude Code](https://claude.ai/claude-code) that shows git info, model, context usage, cost tracking, and update notifications.

![status-line-preview](preview.png)

## What it shows

**Line 1** — Project context
```
📁 project-name  🌿 main*  🤖 Opus 4.6 (1M context)  🌱 85%  ⬆ 2.1.80
```
- 📁 Current directory
- 🌿 Git branch (`*` = uncommitted changes)
- 🤖 Model name
- 🌱 Context window remaining %
- ⬆ New version available (checked daily)

**Line 2** — Cost tracking (powered by [ccusage](https://github.com/ryoppippi/ccusage))
```
💰 $2.36 session / $31.44 today / $31.26 block (35m left) | 🔥 $8.98/hr
```
- 💰 Session / daily / billing block cost + time until reset
- 🔥 Burn rate (cost per hour)

## Requirements

- [Claude Code](https://claude.ai/claude-code)
- [Node.js](https://nodejs.org) (v18+)
- [jq](https://jqlang.github.io/jq/)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/MingyuJeon/cc-statusline/main/install.sh | bash
```

Then restart Claude Code.

The installer will:
1. Install [ccusage](https://github.com/ryoppippi/ccusage) globally (if not already installed)
2. Download the statusline script to `~/.claude/`
3. Configure `statusLine` in `~/.claude/settings.json`

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/MingyuJeon/cc-statusline/main/uninstall.sh | bash
```

## Manual Install

```bash
# 1. Install ccusage
npm install -g ccusage

# 2. Download the script
curl -fsSL https://raw.githubusercontent.com/MingyuJeon/cc-statusline/main/statusline-command.sh \
  -o ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh

# 3. Add to ~/.claude/settings.json
# Add this to your settings.json:
# "statusLine": {
#   "type": "command",
#   "command": "/path/to/home/.claude/statusline-command.sh"
# }
```

## Bonus: Usage Reports

ccusage provides detailed usage reports from your local Claude Code session logs:

```bash
# Monthly usage with model breakdown
ccusage monthly -b

# Daily usage
ccusage daily

# Billing block breakdown
ccusage blocks
```

## How it works

- Reads Claude Code's status line JSON input (stdin) for model, context, and version info
- Uses `git` for branch and dirty state
- Runs `ccusage statusline` for cost tracking (reads local JSONL session logs)
- Version check runs once per day via background `npm view` with `/tmp/claude-version-cache.json`

All data is local. No external APIs are called except npm registry (once/day for version check).

## License

MIT
