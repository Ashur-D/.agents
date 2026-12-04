#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PI_DIR="${HOME}/.pi/agent"
T3_DIR="${HOME}/.t3/userdata"
AGY_FILE="${HOME}/.gemini/config/config.json"

copy_if_exists() {
  local src="$1" dst="$2"
  if [[ -e "$src" ]]; then
    mkdir -p "$(dirname "$dst")"
    cp -r "$src" "$dst"
    echo "  [✓] $src -> $dst"
  fi
}

cmd_sync() {
  echo ":: Syncing local configs -> $REPO_DIR/configs"
  copy_if_exists "$PI_DIR/settings.json" "$REPO_DIR/configs/pi/settings.json"
  copy_if_exists "$T3_DIR/settings.json" "$REPO_DIR/configs/t3/settings.json"
  copy_if_exists "$T3_DIR/client-settings.json" "$REPO_DIR/configs/t3/client-settings.json"
  copy_if_exists "$T3_DIR/keybindings.json" "$REPO_DIR/configs/t3/keybindings.json"
  if [[ -d "$T3_DIR/themes" ]]; then
    mkdir -p "$REPO_DIR/configs/t3/themes"
    cp -r "$T3_DIR/themes/." "$REPO_DIR/configs/t3/themes/"
    echo "  [✓] $T3_DIR/themes -> $REPO_DIR/configs/t3/themes"
  fi
  copy_if_exists "$AGY_FILE" "$REPO_DIR/configs/agy/config.json"

  if [[ -n "$(git -C "$REPO_DIR" status --porcelain configs)" ]]; then
    git -C "$REPO_DIR" add configs
    git -C "$REPO_DIR" commit -m "Sync configs"
    git -C "$REPO_DIR" push
  else
    echo ":: No config changes to push."
  fi
}

cmd_apply() {
  echo ":: Applying $REPO_DIR/configs -> local"
  copy_if_exists "$REPO_DIR/configs/pi/settings.json" "$PI_DIR/settings.json"
  copy_if_exists "$REPO_DIR/configs/t3/settings.json" "$T3_DIR/settings.json"
  copy_if_exists "$REPO_DIR/configs/t3/client-settings.json" "$T3_DIR/client-settings.json"
  copy_if_exists "$REPO_DIR/configs/t3/keybindings.json" "$T3_DIR/keybindings.json"
  if [[ -d "$REPO_DIR/configs/t3/themes" ]]; then
    mkdir -p "$T3_DIR/themes"
    cp -r "$REPO_DIR/configs/t3/themes/." "$T3_DIR/themes/"
    echo "  [✓] $REPO_DIR/configs/t3/themes -> $T3_DIR/themes"
  fi
  copy_if_exists "$REPO_DIR/configs/agy/config.json" "$AGY_FILE"
}

case "${1:-}" in
  sync)  cmd_sync ;;
  apply) cmd_apply ;;
  *)
    echo "Usage: $0 {sync|apply}"
    echo "  sync   Copy local pi/t3/agy configs into repo, commit, and push"
    echo "  apply  Copy repo configs to local pi/t3/agy paths"
    exit 1
    ;;
esac
