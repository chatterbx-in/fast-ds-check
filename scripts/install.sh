#!/usr/bin/env bash
# Installs the fast-ds-check skill for Claude Code and Codex (user scope).
# Usage: curl -fsSL https://raw.githubusercontent.com/chatterbx-in/fast-ds-check/main/scripts/install.sh | bash
set -euo pipefail

REPO="https://github.com/chatterbx-in/fast-ds-check"
NAME="fast-ds-check"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v git >/dev/null 2>&1 || { echo "git is required" >&2; exit 1; }
git clone --quiet --depth 1 "$REPO" "$TMP/repo"

for TARGET in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$TARGET"
  rm -rf "${TARGET:?}/$NAME"
  cp -R "$TMP/repo/skills/$NAME" "$TARGET/$NAME"
  echo "Installed $NAME to $TARGET/$NAME"
done

echo "Done. Restart Claude Code or Codex if the skill does not appear."
echo "Reminder: this is a checking tool, not advice from a CA or tax professional."
