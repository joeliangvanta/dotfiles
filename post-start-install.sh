#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p ~/.config/git
ln -sf "$DOTFILES_DIR/git/ignore" ~/.config/git/ignore
ln -sf "$DOTFILES_DIR/CLAUDE.md" ~/CLAUDE.md

if [[ -n "${EFS_MOUNT_POINT:-}" ]] && mountpoint -q "$EFS_MOUNT_POINT"; then
  # A custom post-start hook replaces Obsidian's default EFS hook, so run it
  # explicitly to link .claude, .claude.json, gh/pup config and Codex auth onto EFS.
  /workspaces/obsidian/.devcontainer/bin/default-post-install-efs-hook

  mkdir -p "$EFS_MOUNT_POINT/.ai-dev"
  [ -e ~/.ai-dev ] || ln -s "$EFS_MOUNT_POINT/.ai-dev" ~/.ai-dev
fi

# The repo checkout is per-instance; .ai-dev lives on EFS.
[ -e /workspaces/obsidian/.ai-dev ] || ln -s ~/.ai-dev /workspaces/obsidian/.ai-dev
