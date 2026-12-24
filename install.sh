#!/usr/bin/env bash

set -e

echo "This requires Xcode Commandline Tools to be installed"
echo -n "(y/n) "
read xctinstalled

if [ "$xctinstalled" != "y" ]; then
  echo "exiting..."
  exit 1
fi

if [ "$BASH" != "/bin/bash" ]; then
  echo "BASH is not the default Burnshell, exit"
  exit 1
fi

SYSTEM=$(uname -s)

DATE=$(date +"%s")

case "$SYSTEM" in

Darwin)
  echo "Found Darwin environment"
  if ! command -v brew >/dev/null; then
    echo "Brew not found"
    exit 2
  fi
  brew install font-meslo-lg-nerd-font
  brew install python3 ruby
  brew install tmux fish nvim vifm
  brew install node
  brew install starship go pyenv pyenv-virtualenv autojump keychain
  brew install fzf git-delta bat gnu-sed rg fd lazygit trivy ast-grep tree-sitter-cli
  brew install graphviz harfbuzz coreutils libevent \
    reattach-to-user-namespace maven tree ssh-copy-id wakeonlan \
    wget xz sqlite urlview psutils

  export TEXMF_LOCATION=Library/
  ;;
Linux)
  echo "Found Linux environment"
  # think about checking if tmux, vim and stuff are installed
  ;;
*)
  echo "Unknown System! Bailing out..."
  exit 1
  ;;

esac

function create_if_not_exists() {
  if [ ! -d $1 ]; then
    mkdir $1
  fi
}

function backup_if_exists() {
  if [ -e $1 ] || [ -L $1 ]; then
    mv $1 $1.$DATE
  fi
}

function create_symlink() {
  backup_if_exists $2
  echo "Creating symlink for $1 to $2"
  ln -s $1 $2
}

BRANCH=${DOTFILES_BRANCH:-master}
if [ ! -d ~/.dotfiles ]; then
  git clone --branch "$BRANCH" https://github.com/cwr10010/dotfiles.git ~/.dotfiles
else
  # update an existing clone. Older ones track fish_variables, which fish
  # rewrites all the time and would block the pull, so set it aside.
  VARS=config/fish/fish_variables
  SAVED=~/fish_variables.$DATE
  if git -C ~/.dotfiles ls-files --error-unmatch "$VARS" >/dev/null 2>&1; then
    cp ~/.dotfiles/$VARS "$SAVED"
    git -C ~/.dotfiles checkout -q HEAD -- "$VARS"
  fi
  updated=true
  git -C ~/.dotfiles checkout -q "$BRANCH" &&
    git -C ~/.dotfiles pull --ff-only origin "$BRANCH" || updated=false
  if [ -f "$SAVED" ]; then
    cp "$SAVED" ~/.dotfiles/$VARS
  fi
  if [ "$updated" != true ]; then
    echo "Could not update ~/.dotfiles, please check it with git status"
    exit 1
  fi
fi

# left over from oh-my-fish, would still load it
if [ -e ~/.dotfiles/config/fish/conf.d/omf.fish ]; then
  mv ~/.dotfiles/config/fish/conf.d/omf.fish ~/omf.fish.$DATE
fi

create_if_not_exists ~/.config
create_symlink ~/.dotfiles/config/alacritty ~/.config/alacritty
create_symlink ~/.dotfiles/config/nvim ~/.config/nvim
mkdir -p ~/.dotfiles/config/tmux
create_symlink ~/.dotfiles/config/tmux ~/.config/tmux
if [ ! -d ~/.config/tmux/plugins/catppuccin/tmux ]; then
  git clone --branch v2.1.3 https://github.com/catppuccin/tmux.git ~/.config/tmux/plugins/catppuccin/tmux
fi
create_symlink ~/.dotfiles/config/fish ~/.config/fish
create_symlink ~/.dotfiles/config/starship ~/.config/starship

create_symlink ~/.dotfiles/tmux.conf ~/.tmux.conf
rm -rf ~/.tmux/plugins/*
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
sh ~/.tmux/plugins/tpm/bin/install_plugins

if [ "$SYSTEM" = "Darwin" ]; then
  create_symlink ~/.dotfiles/texmf ~/Library/texmf
fi

# install the plugins listed in config/fish/fish_plugins
# fisher drops plugins from fish_plugins if a download fails, so keep a copy
PLUGINS=~/.dotfiles/config/fish/fish_plugins
cp "$PLUGINS" "$PLUGINS.bak"
fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher update' || echo "fisher bootstrap failed, please run it again later"
mv "$PLUGINS.bak" "$PLUGINS"

# default venv, activated by conf.d/pyenv_default.fish
if [ ! -d "$HOME/.pyenv/versions/default" ]; then
  # based on the Homebrew python, nothing to compile
  pyenv virtualenv system default
fi

# Homebrew disabled the alacritty cask, as the app isn't notarized
if [ "$SYSTEM" = "Darwin" ] && [ ! -d /Applications/Alacritty.app ]; then
  echo "Please install Alacritty from https://github.com/alacritty/alacritty/releases"
fi

exit 0
