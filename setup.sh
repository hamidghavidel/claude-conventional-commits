#!/bin/bash
set -e

SKILL_DIR="$HOME/.claude/skills/conventional-commits"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing claude-conventional-commits skill..."

# Create the skills directory
mkdir -p "$SKILL_DIR"

# Copy the SKILL.md file
cp "$SCRIPT_DIR/skills/conventional-commits/SKILL.md" "$SKILL_DIR/"

echo "✓ Skill installed to $SKILL_DIR"
echo ""
echo "Usage: /conventional-commits or /cc"
