# If not running interactively, don't do anything.
[[ $- != *i* ]] && return

path_add() {
  [[ -d "$1" && ":$PATH:" != *":$1:"* ]] && PATH="$PATH:$1"
}

export EDITOR="${EDITOR:-nvim}"
export SUDO_EDITOR="${SUDO_EDITOR:-$EDITOR}"
export BAT_THEME="${BAT_THEME:-ansi}"

export MANROFFOPT="${MANROFFOPT:--c}"
if command -v bat >/dev/null 2>&1; then
  export MANPAGER="${MANPAGER:-sh -c 'col -bx | bat -l man -p'}"
fi

path_add "$HOME/.local/bin"

export GOPATH="${GOPATH:-$HOME/go}"
path_add /usr/local/go/bin
path_add "$GOPATH/bin"
export PATH
unset -f path_add

# History control
shopt -s histappend
HISTCONTROL=ignoreboth
HISTSIZE=32768
HISTFILESIZE="${HISTSIZE}"

# Autocompletion
if [[ ! -v BASH_COMPLETION_VERSINFO && -f /usr/share/bash-completion/bash_completion ]]; then
  source /usr/share/bash-completion/bash_completion
fi

# Ensure command hashing is off for mise.
set +h

[[ -f ~/.config/bash/aliases ]] && source ~/.config/bash/aliases
[[ -f ~/.config/bash/functions ]] && source ~/.config/bash/functions

export NVM_DIR="$HOME/.config/nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate bash)"
fi

if [[ ${TERM:-} != "dumb" ]] && command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init bash)"
fi

if command -v try >/dev/null 2>&1; then
  try() {
    unset -f try
    eval "$(SHELL=/bin/bash command try init ~/Work/tries)"
    try "$@"
  }
fi

if command -v fzf >/dev/null 2>&1; then
  [[ -f /usr/share/fzf/completion.bash ]] && source /usr/share/fzf/completion.bash
  [[ -f /usr/share/fzf/key-bindings.bash ]] && source /usr/share/fzf/key-bindings.bash
fi

[[ -f ~/.inputrc ]] && bind -f ~/.inputrc

