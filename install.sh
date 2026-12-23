#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"
BACKUP_ROOT="$REPO_DIR/.install-backups/$TIMESTAMP"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"

SKILL_TARGETS=(
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
  "$HOME/.gemini/config/skills"
)

unique_backup_path() {
  local dst="$1"
  local rel="${dst#"$HOME"/}"
  if [ "$rel" = "$dst" ]; then
    rel="${dst#/}"
  fi

  local base="$BACKUP_ROOT/$rel"
  local candidate="$base"
  local counter=1

  while [ -e "$candidate" ] || [ -L "$candidate" ]; do
    candidate="${base}.${counter}"
    counter=$((counter + 1))
  done

  mkdir -p "$(dirname "$candidate")"
  printf '%s\n' "$candidate"
}

link_file() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "Already linked $dst -> $src"
    return
  fi

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local backup
    backup="$(unique_backup_path "$dst")"
    mv "$dst" "$backup"
    echo "Backed up existing $dst -> $backup"
  fi

  ln -s "$src" "$dst"
  echo "Linked $dst -> $src"
}

prune_stale_skill_links() {
  local target_dir="$1"
  [ -d "$target_dir" ] || return

  for entry in "$target_dir"/*; do
    [ -L "$entry" ] || continue
    local link_target
    link_target="$(readlink "$entry")"
    case "$link_target" in
      "$REPO_DIR/skills/"*)
        if [ ! -f "$link_target/SKILL.md" ]; then
          rm "$entry"
          echo "Removed stale skill link $entry -> $link_target"
        fi
        ;;
    esac
  done
}

echo "==> Linking global AGENTS.md"
link_file "$REPO_DIR/AGENTS.md" "$CODEX_DIR/AGENTS.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_file "$REPO_DIR/AGENTS.md" "$HOME/.gemini/GEMINI.md"

echo "==> Linking skills from $REPO_DIR/skills"
skill_count=0
if [ -d "$REPO_DIR/skills" ]; then
  for skill_dir in "$REPO_DIR"/skills/*/; do
    [ -f "${skill_dir}SKILL.md" ] || continue
    skill_dir="${skill_dir%/}"
    skill_name="$(basename "$skill_dir")"
    for target_dir in "${SKILL_TARGETS[@]}"; do
      link_file "$skill_dir" "$target_dir/$skill_name"
    done
    skill_count=$((skill_count + 1))
  done
fi

for target_dir in "${SKILL_TARGETS[@]}"; do
  prune_stale_skill_links "$target_dir"
done

if [ "$skill_count" -eq 0 ]; then
  echo "No skills found yet in $REPO_DIR/skills (add skills/<name>/SKILL.md and re-run)."
else
  echo "Linked $skill_count skill(s)."
fi

echo "Done."
