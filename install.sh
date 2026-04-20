#!/usr/bin/env bash
# Claude Plugins Installer / Updater
# Usage: curl -fsSL https://raw.githubusercontent.com/Chimmy-Ultra/claude-plugins/main/install.sh | bash

set -e

REPO_URL="https://github.com/Chimmy-Ultra/claude-plugins.git"
REPO_DIR="$HOME/.claude/claude-plugins-repo"
SKILLS_SRC="$REPO_DIR/skills"
SKILLS_DST="$HOME/.claude/skills"

echo "=== Claude Plugins Installer ==="

# Clone or update repo
if [ -d "$REPO_DIR/.git" ]; then
  echo ">> Updating existing repo..."
  cd "$REPO_DIR" && git pull
else
  echo ">> Cloning repo..."
  git clone "$REPO_URL" "$REPO_DIR"
fi

# Create skills dir if needed
mkdir -p "$SKILLS_DST"

# Copy each skill
for skill_dir in "$SKILLS_SRC"/*/; do
  skill_name=$(basename "$skill_dir")
  echo ">> Installing skill: $skill_name"
  rm -rf "$SKILLS_DST/$skill_name"
  cp -r "$skill_dir" "$SKILLS_DST/$skill_name"
done

echo ""
echo "✓ Done! Installed skills:"
ls "$SKILLS_DST"
echo ""
echo "Restart Claude Code to load updated skills."
