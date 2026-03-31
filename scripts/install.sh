#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$ROOT/files/home"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$HOME/config-backup-$STAMP"

mkdir -p "$BACKUP_DIR"

backup_if_exists() {
  local target="$1"
  if [ -e "$target" ] || [ -L "$target" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "${target#$HOME/}")"
    cp -R "$target" "$BACKUP_DIR/${target#$HOME/}"
  fi
}

while IFS= read -r -d '' path; do
  rel="${path#$SOURCE_DIR/}"
  target="$HOME/$rel"
  backup_if_exists "$target"
done < <(find "$SOURCE_DIR" -mindepth 1 -print0)

rsync -a "$SOURCE_DIR"/ "$HOME"/

chmod +x "$HOME/.local/bin/aerc-ghostty" "$HOME/.local/bin/aerc-gmail-pass" 2>/dev/null || true

echo "Install complete."
echo "Backups, if any, were written to: $BACKUP_DIR"
echo "Search for placeholders with:"
echo "  rg -n 'REPLACE_ME|you@example.com|Your Name' \"$HOME\""
