#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PI_DIR="${HOME}/.pi/agent"
T3_DIR="${HOME}/.t3/userdata"
AGY_FILE="${HOME}/.gemini/config/config.json"
CLAUDE_SKILLS_DIR="${HOME}/.claude/skills"

copy_if_exists() {
  local src="$1" dst="$2"
  if [[ -e "$src" ]]; then
    mkdir -p "$(dirname "$dst")"
    cp -r "$src" "$dst"
    echo "  [✓] $src -> $dst"
  fi
}

# Link dst to src. Anything already at dst that is not a symlink is left alone.
link_path() {
  local src="$1" dst="$2"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    echo "  [!] $dst exists and is not a link, skipped"
    return
  fi
  if [[ "$(readlink "$dst" || true)" != "$src" ]]; then
    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
    echo "  [✓] $dst -> $src"
  fi
}

# Pi reads these straight from the repo, so edits need no copying.
link_all() {
  link_path "$REPO_DIR/configs/pi/zentui.json" "$PI_DIR/zentui.json"
  link_path "$REPO_DIR/configs/pi/extensions/custom-welcome.ts" "$PI_DIR/extensions/custom-welcome.ts"
  local skill
  for skill in "$REPO_DIR"/skills/*/; do
    skill="${skill%/}"
    link_path "$skill" "$CLAUDE_SKILLS_DIR/$(basename "$skill")"
  done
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

  link_all

  if [[ -n "$(git -C "$REPO_DIR" status --porcelain configs skills)" ]]; then
    git -C "$REPO_DIR" add configs skills
    git -C "$REPO_DIR" status --short configs skills
    git -C "$REPO_DIR" commit -m "Sync configs and skills" -- configs skills
    git -C "$REPO_DIR" push
  else
    echo ":: No config or skill changes to push."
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
  link_all
}

case "${1:-}" in
  sync)  cmd_sync ;;
  apply) cmd_apply ;;
  *)
    echo "Usage: $0 {sync|apply}"
    echo "  sync   Copy local pi/t3/agy configs into repo, commit with skills, and push"
    echo "  apply  Copy repo configs to local pi/t3/agy paths, link Pi extras and Claude Code skills"
    exit 1
    ;;
esac
