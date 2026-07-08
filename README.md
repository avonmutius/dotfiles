# Dotfiles

Easy first migration set from the Omarchy machine.

## What is included

- Neovim / LazyVim: `.config/nvim`
- Bash aliases/functions/startup: `.bashrc`, `.bash_profile`, `.inputrc`, `.config/bash`
- Prompt: `.config/starship.toml`
- Lazygit: `.config/lazygit`
- Tmux: `.config/tmux`
- Git defaults: `.config/git`
- Terminals: `.config/ghostty`, `.config/kitty`, `.config/alacritty`

This intentionally does not include Hyprland, Waybar, Walker, Mako, wallpapers, monitor setup, or other desktop-specific Omarchy config yet.

## Install on another Arch machine

Install the useful base packages first:

```bash
sudo pacman -S --needed - < packages-easy.txt
```

For the broader everyday CLI/QoL tools, use:

```bash
sudo pacman -S --needed - < packages-qol.txt
```

Then link the configs:

```bash
./install-easy.sh
```

The installer moves existing files out of the way as `*.backup.YYYYmmdd-HHMMSS` before creating symlinks.

## Notes

The Git config includes your name, email, and GitHub credential helper. On the work machine, run:

```bash
gh auth login
```

Neovim bootstraps Lazy on first launch. Open `nvim`, then run `:Lazy sync` if plugins do not install automatically.
