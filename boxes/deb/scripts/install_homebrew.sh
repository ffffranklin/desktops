#!/bin/bash

echo "==> Installing brew..."

sudo mkdir -p /home/linuxbrew/.linuxbrew
sudo git clone --depth=1 https://github.com/Homebrew/brew /home/linuxbrew/.linuxbrew/Homebrew
sudo mkdir -p /home/linuxbrew/.linuxbrew/bin
sudo ln -s ../Homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew
sudo chown -R $(whoami) /home/linuxbrew/.linuxbrew

echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.profile
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

brew --version
brew doctor