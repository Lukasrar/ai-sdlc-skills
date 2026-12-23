#!/usr/bin/env bash
# Links the skills in this repo into ~/.claude/skills. Safe to run again.
# Usage: scripts/install.sh [skill ...]   (default: every skill)
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
dest="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

if [ "$#" -eq 0 ]; then
  for dir in "$repo"/skills/*/; do
    set -- "$@" "$(basename "$dir")"
  done
fi

mkdir -p "$dest"
failed=0

for name in "$@"; do
  source="$repo/skills/$name"
  target="$dest/$name"

  if [ ! -f "$source/SKILL.md" ]; then
    echo "not found: $name" >&2
    failed=1
  elif [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    echo "already linked: $name"
  elif [ -e "$target" ] || [ -L "$target" ]; then
    echo "skipped: $target already exists and was not changed" >&2
    failed=1
  else
    ln -s "$source" "$target"
    echo "linked: $name -> $target"
  fi
done

exit "$failed"
