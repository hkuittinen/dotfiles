# Prompt
source "$ZDOTDIR/prompt.zsh"

# Vim mode
source "$ZDOTDIR/vim_mode.zsh"

# Turn off beep/bell sound
unsetopt BEEP

# History
setopt SHARE_HISTORY 
setopt HIST_IGNORE_DUPS 

# Completion
source "$ZDOTDIR/completions/completion.zsh"

# Node version manager
(( $+commands[fnm] )) && eval "$(fnm env --use-on-cd --shell zsh)"

# Aliases
alias {vi,vim}="nvim"
alias lgit="lazygit"
alias image="imv"
alias video="mpv"
alias pwdc="pwd | wl-copy"
alias soulseek="nicotine"
alias wifi="impala"
alias bluetooth="bluetui"
alias usb="bashmount"

alias gamecube="dolphin-emu"

# Shut down after confirmation (Enter defaults to yes)
off() {
  local reply
  read -k 1 "reply?Are you sure? (Y/n) "
  [[ $reply != $'\n' ]] && echo
  case $reply in
    [Yy]|$'\n') systemctl poweroff ;;
  esac
}

# Yazi file manager: cd to its directory on quit (q), or stay put (Q)
function yazi() {
  local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
  command rm -f -- "$tmp"
}
