#!/usr/bin/env bash
set -euo pipefail

# ============================================
# Dev Toolkit Installer
# Installs Claude Code agents + skills into any project
# Usage: ~/tools/dev-toolkit/install.sh [target-project-path]
# ============================================

TOOLKIT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${1:-.}"

# Resolve to absolute path
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist."
    exit 1
fi
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

echo "=== Dev Toolkit Installer ==="
echo "Source:  $TOOLKIT_DIR"
echo "Target:  $TARGET_DIR"
echo ""

# 1. Create .claude directory structure
echo "[1/5] Creating .claude/ directory structure..."
mkdir -p "$TARGET_DIR/.claude/agents"
mkdir -p "$TARGET_DIR/.claude/skills"

# 2. Copy agents (overwrite existing)
echo "[2/5] Installing agents..."
AGENT_COUNT=0
for agent_file in "$TOOLKIT_DIR/agents/"*.md; do
    if [ -f "$agent_file" ]; then
        cp "$agent_file" "$TARGET_DIR/.claude/agents/"
        AGENT_COUNT=$((AGENT_COUNT + 1))
    fi
done
echo "  $AGENT_COUNT agents installed"

# 3. Copy skills (overwrite existing)
echo "[3/5] Installing skills..."
SKILL_COUNT=0
for skill_dir in "$TOOLKIT_DIR/skills"/*/; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        mkdir -p "$TARGET_DIR/.claude/skills/$skill_name"
        cp "$skill_dir"* "$TARGET_DIR/.claude/skills/$skill_name/" 2>/dev/null || true
        SKILL_COUNT=$((SKILL_COUNT + 1))
    fi
done
echo "  $SKILL_COUNT skills installed"

# 4. Merge settings.json (additive — don't overwrite existing)
echo "[4/5] Setting up permissions..."
if [ -f "$TARGET_DIR/.claude/settings.json" ]; then
    echo "  .claude/settings.json already exists — skipping (manual merge if needed)"
else
    cp "$TOOLKIT_DIR/templates/settings.json.template" "$TARGET_DIR/.claude/settings.json"
    echo "  settings.json created"
fi

# 5. Append methodology to CLAUDE.md
echo "[5/5] Setting up methodology..."
METHODOLOGY_MARKER="## Dev Toolkit Methodology"
if [ -f "$TARGET_DIR/CLAUDE.md" ]; then
    if grep -q "$METHODOLOGY_MARKER" "$TARGET_DIR/CLAUDE.md"; then
        echo "  Methodology already in CLAUDE.md — skipping"
    else
        echo "" >> "$TARGET_DIR/CLAUDE.md"
        echo "---" >> "$TARGET_DIR/CLAUDE.md"
        echo "" >> "$TARGET_DIR/CLAUDE.md"
        cat "$TOOLKIT_DIR/templates/CLAUDE.methodology.md" >> "$TARGET_DIR/CLAUDE.md"
        echo "  Methodology appended to CLAUDE.md"
    fi
else
    cp "$TOOLKIT_DIR/templates/CLAUDE.methodology.md" "$TARGET_DIR/CLAUDE.md"
    echo "  CLAUDE.md created with methodology"
fi

# Auto-detect stack
echo ""
echo "=== Stack Detection ==="
STACK="unknown"
if [ -f "$TARGET_DIR/pyproject.toml" ] || [ -f "$TARGET_DIR/requirements.txt" ] || [ -f "$TARGET_DIR/setup.py" ] || [ -f "$TARGET_DIR/Pipfile" ]; then
    STACK="python"
elif [ -f "$TARGET_DIR/package.json" ]; then
    STACK="javascript"
elif [ -f "$TARGET_DIR/go.mod" ]; then
    STACK="go"
elif [ -f "$TARGET_DIR/Cargo.toml" ]; then
    STACK="rust"
elif [ -f "$TARGET_DIR/Gemfile" ]; then
    STACK="ruby"
fi
echo "  Detected stack: $STACK"

cat > "$TARGET_DIR/.claude/toolkit-config.json" <<EOF
{
  "version": "1.0.0",
  "stack": "$STACK",
  "installedAt": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "source": "$TOOLKIT_DIR"
}
EOF

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Installed:"
echo "  $AGENT_COUNT agents"
echo "  $SKILL_COUNT skills"
echo "  CLAUDE.md methodology"
echo "  settings.json permissions"
echo ""
echo "Usage in Claude Code:"
echo "  /research \"your business idea\"    — Full research cascade"
echo "  /product                           — Product pipeline (PRD -> API -> Security)"
echo "  /arch-review                       — Architecture review + ADR"
echo "  /full-review                       — All quality checkers"
echo "  /quality-gate                      — Quick pre-commit check"
