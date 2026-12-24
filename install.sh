#!/usr/bin/env bash
# Links shared/ everywhere, then macos/ or linux/. Usage: ./install.sh [-n] [package ...]

set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"

SHARED=(
  "vim:shared/vim/.vimrc:$HOME/.vimrc"
  "tmux:shared/tmux/.tmux.conf:$HOME/.tmux.conf"
  "nvim:shared/nvim:$HOME/.config/nvim"
  "kitty:shared/kitty:$HOME/.config/kitty"
  "claude:shared/claude/CLAUDE.md:$HOME/.claude/CLAUDE.md"
  "claude:shared/claude/rules:$HOME/.claude/rules"
  "claude:shared/claude/settings.json:$HOME/.claude/settings.json"
  "claude:shared/claude/skills:$HOME/.claude/skills"
  "git:shared/git/ignore:$HOME/.config/git/ignore"
)

MACOS=(
  "zsh:macos/zsh/.zshrc:$HOME/.zshrc"
)

LINUX=(
  "hypr:linux/hypr:$HOME/.config/hypr"
  "fuzzel:linux/fuzzel:$HOME/.config/fuzzel"
  "dictation:linux/quickshell/dictation:$HOME/.config/quickshell/dictation"
  "bar:linux/quickshell/bar:$HOME/.config/quickshell/bar"
  "bin:linux/bin/hypr-helpers.sh:$HOME/.local/bin/hypr-helpers.sh"
  "bin:linux/bin/hypr-logout.sh:$HOME/.local/bin/hypr-logout.sh"
  "bin:linux/bin/hyprsimple-require.sh:$HOME/.local/bin/hyprsimple-require.sh"
  "bin:linux/bin/hyprsimple-theme-deliver.sh:$HOME/.local/bin/hyprsimple-theme-deliver.sh"
  "bin:linux/bin/hyprsimple-theme-picker.sh:$HOME/.local/bin/hyprsimple-theme-picker.sh"
  "bin:linux/bin/hyprsimple-thumbnails.sh:$HOME/.local/bin/hyprsimple-thumbnails.sh"
  "bin:linux/bin/hyprsimple-wallpaper-picker.sh:$HOME/.local/bin/hyprsimple-wallpaper-picker.sh"
  "bin:linux/bin/live-wallpaper-toggle.sh:$HOME/.local/bin/live-wallpaper-toggle.sh"
  "bin:linux/bin/show-keybindings.sh:$HOME/.local/bin/show-keybindings.sh"
  "bin:linux/bin/theme-apply-templates.sh:$HOME/.local/bin/theme-apply-templates.sh"
  "bin:linux/bin/theme-switcher.sh:$HOME/.local/bin/theme-switcher.sh"
  "bin:linux/bin/wallpaper-switcher.sh:$HOME/.local/bin/wallpaper-switcher.sh"
)

case "$(uname -s)" in
  Darwin) LINKS=("${SHARED[@]}" "${MACOS[@]}") ;;
  Linux) LINKS=("${SHARED[@]}" "${LINUX[@]}") ;;
  *) echo "unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

DRY=""
TARGETS=""
for arg in "$@"; do
  if [ "$arg" = "-n" ]; then DRY="1"; else TARGETS="$TARGETS $arg"; fi
done

for entry in "${LINKS[@]}"; do
  pkg="${entry%%:*}"
  rest="${entry#*:}"
  src="$ROOT/${rest%%:*}"
  dest="${rest#*:}"

  if [ -n "$TARGETS" ]; then
    case " $TARGETS " in *" $pkg "*) ;; *) continue ;; esac
  fi

  if [ -n "$DRY" ]; then
    echo "would link: $dest -> $src"
    continue
  fi
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ]; then
    rm "$dest"
  elif [ -e "$dest" ]; then
    continue
  fi
  ln -s "$src" "$dest"
  echo "linked: $dest -> $src"
done

CLAUDE_HL_REPO="https://github.com/rashedInt32/claude-hl"

if [ -z "$TARGETS" ] || [[ " $TARGETS " == *" claude-hl "* ]]; then
  if command -v claude-hl >/dev/null 2>&1; then
    echo "claude-hl: already installed at $(command -v claude-hl)"
  elif [ -n "$DRY" ]; then
    echo "would install: claude-hl from $CLAUDE_HL_REPO into $HOME/.local/bin"
  elif ! command -v cargo >/dev/null 2>&1; then
    echo "claude-hl: cargo not found, install rust first (pacman -S rustup or brew install rust)" >&2
  else
    cargo install --git "$CLAUDE_HL_REPO" --root "$HOME/.local"
    echo "installed: claude-hl -> $HOME/.local/bin/claude-hl"
  fi
fi
