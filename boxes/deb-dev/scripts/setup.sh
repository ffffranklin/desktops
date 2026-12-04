#!/usr/bin/env bash

# script/setup: Set up environment by configuration or installing new software.

/vagrant/scripts/bootstrap.sh
/vagrant/scripts/projects.sh

#----- ZSH BEGINS ------#

if grep -Fxq "zsh" /etc/shells
then
    echo "==> Regisration found for \"zsh\"…"
else
    echo "==> Register \"zsh\" shell…"
    command -v zsh | sudo tee -a /etc/shells
fi

# echo "==> Set \"zsh\" as default shell…"
# sudo chsh -s $(which zsh) $(whoami)

#----- ZSH ENDS ------#

#----- BASH BEGINS ------#

echo "==> Bootstrap bash dotfiles…"
$HOME/Projects/desktops/lib/bash/bootstrap.sh --force

#----- BASH ENDS ------#

#----- NODE BEGINS ------#

echo "==> Install latest LTS version of NodeJS…"
eval "$(fnm env --use-on-cd --shell bash)"
fnm install --lts

if ! which corepack &> /dev/null && [ ! -x "$(which corepack)" ]; then
    echo "==> Install NodeJS corepack (for pnpm)…"
    npm install -g corepack && corepack enable
fi;

#----- NODE ENDS ------#

#----- LLAMA BEGINS ------#

if [ ! -d ~/Workspace/llms/llama.cpp/build-hip ]; then
    echo "==> llama.cpp server build not detected"

    echo "==> Install build deps for llama.cpp"
    sudo apt-get install -y build-essential gcc-multilib cmake ninja-build

    echo "==> Remove conflicting brew packages"
    brew uninstall --ignore-dependencies gcc binutils

    echo "==> Install llama.cpp…"
    /vagrant/scripts/llama.cpp/update.sh

    echo "==> Restore conflicting brew packages as deps"
    brew install --as-dependency -y gcc binutils
else
    echo "==> llama.cpp server build detected, continuing…"
fi;

#----- LLAMA ENDS ------#
