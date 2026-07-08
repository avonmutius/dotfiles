#!/usr/bin/env bash
set -euo pipefail

dotfiles_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
timestamp="$(date +%Y%m%d-%H%M%S)"

link_item() {
  local rel_path="$1"
  local src="$dotfiles_dir/$rel_path"
  local dst="$HOME/$rel_path"

  if [[ ! -e "$src" && ! -L "$src" ]]; then
    echo "missing source: $src" >&2
    return 1
  fi

  mkdir -p "$(dirname -- "$dst")"

  if [[ -L "$dst" && "$(readlink -- "$dst")" == "$src" ]]; then
    echo "already linked: $rel_path"
    return 0
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    mv -- "$dst" "$dst.backup.$timestamp"
    echo "backed up: $rel_path"
  fi

  ln -s -- "$src" "$dst"
  echo "linked: $rel_path"
}

link_item ".config/nvim"
link_item ".bashrc"
link_item ".bash_profile"
link_item ".inputrc"
link_item ".config/bash"
link_item ".config/starship.toml"
link_item ".config/lazygit"
link_item ".config/git"
link_item ".config/tmux"
link_item ".config/ghostty"
link_item ".config/kitty"
link_item ".config/alacritty"

echo "done"
