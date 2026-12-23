#!/bin/sh
set -eu
cd "$(dirname "$0")"
: "${HOME:?Set HOME before installing}"
case ${1:-both} in
  both) set -- "$HOME/.agents/skills" "$HOME/.claude/skills" ;;
  codex) set -- "$HOME/.agents/skills" ;;
  claude) set -- "$HOME/.claude/skills" ;;
  *) echo 'Usage: sh install.sh [both|codex|claude]' >&2; exit 2 ;;
esac
for base do
  dest="$base/close-chat"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "Keeping existing installation at $dest"
    continue
  fi
  mkdir -p "$base"
  mkdir "$dest"
  mkdir "$dest/agents"
  cp agents/openai.yaml "$dest/agents/"
  cp SKILL.md "$dest/"
  echo "Installed close-chat at $dest"
done
