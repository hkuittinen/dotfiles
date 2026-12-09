export XDG_CONFIG_HOME="$HOME/.config"

export ZDOTDIR="$HOME/.config/zsh"
export HISTFILE="$ZDOTDIR/.zsh_history"
export HISTSIZE=1000
export SAVEHIST=1000

export EDITOR="nvim"
export VISUAL="nvim"

# Claude Code clamps to 256 colors inside tmux; tmux.conf already forces RGB, so allow truecolor
export CLAUDE_CODE_TMUX_TRUECOLOR=1

export ELECTRON_OZONE_PLATFORM_HINT="wayland"

path+=("$ZDOTDIR/scripts")
path+=("$HOME/.local/bin")

[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"
