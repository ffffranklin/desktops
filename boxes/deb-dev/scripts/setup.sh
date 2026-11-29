#!/bin/sh

# script/setup: Set up environment by configuration or installing new software.

/vagrant/scripts/bootstrap.sh

# Set-up zsh as default shell

echo "==> Default shell to zsh…"
sudo chsh -s $(which zsh)