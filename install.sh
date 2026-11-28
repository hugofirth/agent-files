#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"

link_file() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    local backup="${dst}.bak.${TIMESTAMP}"
    mv "$dst" "$backup"
    echo "Backed up existing $dst -> $backup"
  fi

  ln -sfn "$src" "$dst"
  echo "Linked $dst -> $src"
}

echo "==> Linking global AGENTS.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.codex/AGENTS.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.gemini/config/rules/AGENTS.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.gemini/GEMINI.md"

echo "==> Linking skills from $REPO_DIR/skills"
skill_count=0
if [ -d "$REPO_DIR/skills" ]; then
  for skill_dir in "$REPO_DIR"/skills/*/; do
    [ -f "${skill_dir}SKILL.md" ] || continue
    skill_dir="${skill_dir%/}"
    skill_name="$(basename "$skill_dir")"
    link_file "$skill_dir" "$HOME/.agents/skills/$skill_name"
    link_file "$skill_dir" "$HOME/.claude/skills/$skill_name"
    skill_count=$((skill_count + 1))
  done
fi

if [ "$skill_count" -eq 0 ]; then
  echo "No skills found yet in $REPO_DIR/skills (add skills/<name>/SKILL.md and re-run)."
else
  echo "Linked $skill_count skill(s)."
fi

echo "Done."
