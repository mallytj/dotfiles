# --- Environment Variables ---
export PATH="$HOME/.local/bin:$PATH"
export PATH="/Users/mally/.antigravity/antigravity/bin:$PATH"
export PATH="$PATH:$(go env GOPATH)/bin"
export OBSIDIAN_VAULT="$HOME/Documents/Vault/Mally"

# --- History --- 
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# --- Shell Behaviour ---
setopt AUTOCD
setopt NOBEEP
setopt CORRECT
# Sorts 1...9,10 instead of 1,10,2...9
setopt NUMERIC_GLOB_SORT

# -- Smart Directory Navigation --- 
eval "$(zoxide init zsh)"

# --- Completion ---
autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# --- Sourcing Modules ---
source "$ZDOTDIR/prompt.zsh"
source "$ZDOTDIR/fzf.zsh"
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/plugins.zsh"
source "$ZDOTDIR/bindings.zsh"
