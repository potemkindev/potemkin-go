#!/usr/bin/env bash
set -euo pipefail

# potemkin-go installer
# Copies framework files into the current project's .claude/ directory

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.}"

echo "potemkin-go: Installing into ${TARGET_DIR}"

# Verify target is a git repo
if [ ! -d "${TARGET_DIR}/.git" ]; then
    echo "Error: ${TARGET_DIR} is not a git repository. Run 'git init' first."
    exit 1
fi

# Create directories
mkdir -p "${TARGET_DIR}/.claude/agents/toolbox"
mkdir -p "${TARGET_DIR}/.claude/commands"
mkdir -p "${TARGET_DIR}/templates"

# Copy agents
echo "  → Copying agent definitions..."
cp "${SCRIPT_DIR}/agents/"*.md "${TARGET_DIR}/.claude/agents/"
cp "${SCRIPT_DIR}/agents/toolbox/"*.md "${TARGET_DIR}/.claude/agents/toolbox/" 2>/dev/null || true

# Copy agent README
if [ -f "${SCRIPT_DIR}/agents/README.md" ]; then
    cp "${SCRIPT_DIR}/agents/README.md" "${TARGET_DIR}/.claude/agents/"
fi

# Copy commands
echo "  → Copying skills (slash commands)..."
cp "${SCRIPT_DIR}/commands/"*.md "${TARGET_DIR}/.claude/commands/"

# Copy templates
echo "  → Copying project templates..."
cp -r "${SCRIPT_DIR}/templates/"* "${TARGET_DIR}/templates/"

# Copy MCP config (don't overwrite if exists)
if [ ! -f "${TARGET_DIR}/.mcp.json" ]; then
    echo "  → Creating .mcp.json (Codex MCP)..."
    cp "${SCRIPT_DIR}/.mcp.json" "${TARGET_DIR}/.mcp.json"
else
    echo "  → .mcp.json already exists, skipping."
fi

# Check if Codex is available
if command -v codex &>/dev/null; then
    echo "  ✓ Codex found — dual-review enabled."
else
    echo "  ⚠ Codex not found — dual-review will be unavailable."
    echo "    Install: npm install -g @openai/codex"
fi

echo ""
echo "potemkin-go: Installation complete!"
echo ""
echo "Next steps:"
echo "  1. cd ${TARGET_DIR}"
echo "  2. claude"
echo "  3. /init"
echo ""
