#!/bin/sh

# script/bootstrap: Resolve all dependencies that the application requires to
#                   run.

set -e

cd "/vagrant/homebrew"

if [ -f "Brewfile" ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

  echo "==> Compare Homebrew state…"
  brew bundle check >/dev/null 2>&1 || {
    echo "==> Installing Homebrew dependencies…"
    brew bundle
  }
fi

cd "-"