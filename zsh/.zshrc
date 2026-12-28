HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
setopt auto_cd auto_pushd pushd_ignore_dups pushdminus

fpath=(
  "$HOME/dotfiles/config/zsh.d"
  "${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh/site-functions"
  $fpath
)
autoload -Uz compinit
compinit
eval "$(mise activate zsh)"

# Prompt
export FZF_DEFAULT_OPTS="--height 40% --border"
source <(fzf --zsh)
eval "$(starship init zsh)"

# Keybindings
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search
bindkey "^[OA" up-line-or-beginning-search
bindkey "^[OB" down-line-or-beginning-search
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Erlang
export MIX_OS_DEPS_COMPILE_PARTITION_COUNT=$(( $(sysctl -n hw.physicalcpu) / 2 ))

# Completions
(( $+commands[codex] )) && source <(codex completion zsh)
(( $+commands[kubectl] )) && source <(kubectl completion zsh)
if (( $+commands[op] )); then
  eval "$(op completion zsh)"
  compdef _op op
fi
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"
(( $+commands[entire] )) && source <(entire completion zsh)
if command -v wt >/dev/null 2>&1; then
  eval "$(command wt config shell init zsh)"
fi

# User configuration
alias reload='exec $SHELL'
source "$HOME/dotfiles/zsh/git/git.plugin.zsh"
[[ -f "$HOME/.config/functions.zsh" ]] && source "$HOME/.config/functions.zsh"
[[ -f "$HOME/.config/aliases.zsh" ]] && source "$HOME/.config/aliases.zsh"
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"


# Added by Antigravity CLI installer
export PATH="/Users/forest/.local/bin:$PATH"
