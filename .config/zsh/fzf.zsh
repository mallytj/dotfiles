# --- FZF Configuration ---

# Initialize fzf keybindings and completion
source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
source /opt/homebrew/opt/fzf/shell/completion.zsh

export FZF_DEFAULT_COMMAND='fd --type f --hidden --strip-cwd-prefix'

# Swap Ctrl-T and Ctrl-R
# Ctrl-T: History search
# Ctrl-R: File search
bindkey '^T' fzf-history-widget
bindkey '^R' fzf-file-widget

export FZF_DEFAULT_OPTS='
  --height=60%
  --layout=reverse
  --border=rounded
  --prompt="  "
  --pointer="  "
  --preview-window=right:65%:wrap:border-left
'

export EDITOR='nvim'

export _FZF_PREVIEW_CMD='bat --color=always --style=plain,numbers --line-range=:500 {}'
export FZF_CTRL_T_OPTS="--preview '$_FZF_PREVIEW_CMD'"
