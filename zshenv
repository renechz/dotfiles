# export ZDOTDIR=$HOME/.config/zsh
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:=$HOME/.config}"
[[ -d $XDG_CONFIG_HOME/zsh ]] && export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export VISUAL=vim
export EDITOR=$VISUAL

source "$ZDOTDIR/.zshenv"
