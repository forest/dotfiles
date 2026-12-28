#!/bin/sh

#######################################################
# bootstrap.sh
# This script sets up a laptop the way that I like it.
#######################################################

set -e

cd "$(dirname "$0")"

fancy_echo() {
  local fmt="$1"; shift

  printf "\n$fmt\n" "$@"
}

# fancy_echo "Setting MacOs defaults..."
# source ~/dotfiles/set-defaults.sh

if ! command -v brew >/dev/null; then
  fancy_echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
fi

if ! command -v git >/dev/null; then
  brew install git
fi

if ! command -v mise >/dev/null; then
  brew install mise
fi

fancy_echo "Linking dotfiles..."
mise trust mise.toml
./install

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  KEEP_ZSHRC=yes RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

brew bundle

# if [[ ! $(psql -U postgres -c '\du' | grep 'postgres') ]]
# then
#   fancy_echo "Setting up postgres"
#   # ln -sfv /usr/local/opt/postgresql/*.plist ~/Library/LaunchAgents
#   # launchctl load ~/Library/LaunchAgents/homebrew.mxcl.postgresql.plist
#   pg_ctl -D /usr/local/var/postgres start
#   createuser -s postgres
# fi
