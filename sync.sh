#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in .bashrc .bash_profile .bash_logout .zshrc; do
  [[ -f "$HOME/$f" ]] && cp -p "$HOME/$f" "$REPO_DIR/"
done

rsync -a --delete \
  --exclude='variety/' \
  --exclude='zen/' \
  --exclude='mozilla/' \
  --exclude='pulse/' \
  --exclude='dconf/' \
  --exclude='autostart/variety.desktop' \
  --exclude='*.bak' \
  --exclude='*.log' \
  --exclude='micro/buffers/' \
  "$HOME/.config/" "$REPO_DIR/.config/"

echo "Synced configs into $REPO_DIR. Review with: git -C $REPO_DIR status"
