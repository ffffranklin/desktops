#!/bin/sh

# script/setup: Set up environment by configuration or installing new software.

/vagrant/scripts/bootstrap.sh

# Set-up zsh as default shell
if grep -Fxq "zsh" /etc/shells
then
    echo "==> Regisration found for \"zsh\"…"
else
    echo "==> Register \"zsh\" shell…"
    command -v zsh | sudo tee -a /etc/shells
fi

# echo "==> Set \"zsh\" as default shell…"
# sudo chsh -s $(which zsh) $(whoami)