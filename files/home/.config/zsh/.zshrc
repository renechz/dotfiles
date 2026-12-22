# History
HISTFILE="$ZDOTDIR/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history

# Directories
setopt auto_cd auto_pushd pushd_ignore_dups pushd_silent

# Completion
autoload -Uz compinit
compinit -d "$ZDOTDIR/.zcompdump"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Keys: emacs mode. Up and Down search history for the typed prefix.
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
[[ -t 0 ]] && stty -ixon # frees ^Q
bindkey '^P' history-search-backward
bindkey '^Y' accept-and-hold
bindkey '^N' insert-last-word
bindkey '^Q' push-line-or-edit

# Colored ls output
export CLICOLOR=1

# FZF
export FZF_DEFAULT_COMMAND="fd --type file --follow --hidden --exclude .git"

# https://docs.brew.sh/Analytics
export HOMEBREW_NO_ANALYTICS=1

# PATH. /etc/zprofile runs path_helper after .zshenv, so set PATH here.
path=(/opt/homebrew/{,s}bin(N) $path)

eval "$($HOME/.local/bin/mise activate zsh)"
eval "$(zoxide init zsh)"
source <(JUST_COMPLETE=zsh just)

export -U PATH

eval "$(starship init zsh)"

# Plugins. [bootstrap.repos] in the mise config clones them.
# Syntax highlighting must be last.
source ~/.local/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.local/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
