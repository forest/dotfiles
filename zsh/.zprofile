# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# mise
eval "$(mise activate zsh --shims)"

# OrbStack
source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null || :


# Added by Antigravity CLI installer
export PATH="/Users/forest/.local/bin:$PATH"
