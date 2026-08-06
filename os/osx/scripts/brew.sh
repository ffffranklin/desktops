#!/usr/bin/env bash

# Install command-line tools using Homebrew.

# Make sure we’re using the latest Homebrew.
brew update

# Upgrade any already-installed formulae.
brew upgrade

# Save Homebrew’s installed location.
BREW_PREFIX=$(brew --prefix)

# Install GNU core utilities (those that come with macOS are outdated).
# Don’t forget to add `$(brew --prefix coreutils)/libexec/gnubin` to `$PATH`.
brew install coreutils
ln -s "${BREW_PREFIX}/bin/gsha256sum" "${BREW_PREFIX}/bin/sha256sum"

# Install some other useful utilities like `sponge`.
brew install moreutils
# Install GNU `find`, `locate`, `updatedb`, and `xargs`, `g`-prefixed.
brew install findutils
# Install GNU `sed`, overwriting the built-in `sed`. (doesnt work with options)
# brew install gnu-sed --with-default-names
# Install Bash 4.
brew install bash
brew install bash-completion2

# Switch to using brew-installed bash as default shell
if ! fgrep -q "${BREW_PREFIX}/bin/bash" /etc/shells; then
  echo "${BREW_PREFIX}/bin/bash" | sudo tee -a /etc/shells;
  chsh -s "${BREW_PREFIX}/bin/bash";
fi;

# Install `wget` with IRI support. (doesnt work)
#brew install wget --with-iri
brew install wget

# Install GnuPG to enable PGP-signing commits.
brew install gnupg

# Install more recent versions of some macOS tools.
# (doesnt work with options)
# brew install vim --with-override-system-vi
brew install grep
brew install openssh
brew install screen
brew install php
brew install gmp

# Install font tools.
brew tap bramstein/webfonttools
brew install sfnt2woff
brew install sfnt2woff-zopfli
brew install woff2

# Install image minification tools; see https://net2.com/how-to-compress-jpeg-or-png-images-in-linux-using-the-terminal/
brew install optipng
brew install jpegoptim

# Install some CTF tools; see https://github.com/ctfs/write-ups.
#brew install aircrack-ng
#brew install bfg
#brew install binutils
#brew install binwalk
#brew install cifer
#brew install dex2jar
#brew install dns2tcp
#brew install fcrackzip
#brew install foremost
#brew install hashpump
#brew install hydra
#brew install john
#brew install knock
#brew install netpbm
#brew install nmap
#brew install pngcheck
#brew install socat
#brew install sqlmap
#brew install tcpflow
#brew install tcpreplay
#brew install tcptrace
#brew install ucspi-tcp # `tcpserver` etc.
#brew install xpdf
#brew install xz

# Install other useful binaries.
brew install ack
#brew install exiv2
brew install git
brew install git-lfs
brew install lua
brew install lynx
brew install p7zip
brew install pigz
brew install pv
brew install rename
brew install rlwrap
brew install ssh-copy-id
brew install tree
brew install vbindiff
brew install zopfli

# Wordnet (useful for word discovery)
brew install xquartz --cask
brew install wordnet

# Ruby Environment
brew install rbenv ruby-build

# Node Environment
brew install fnm

# Node package manager
brew install pnpm

# Diff so fancy (see gitconfig)
brew install diff-so-fancy

# Image magic (useful for strippign exif data from photos)
brew install imagemagick

# Exif (view photo info)
brew install exif

# Install Aerial Screensaver
brew install aerial --cask

# Virtual box (for Vagrant)
brew install virtualbox --cask

# Vagrant (for os emulation)
brew install vagrant --cask

# Add tmux
brew install tmux

# Add dbeaver tool
brew install dbeaver-community --cask

# Add fd as `find` replacement
brew install fd

# Add inkscape vector graphics editor
brew install --cask inkscape

# Add podman (docker alternative)
brew install podman
brew install --cask podman-desktop

# Add docker (for localstack)
brew install docker
brew install colima # to run docker deamon without docker desktop

# Add localstack
brew install localstack/tap/localstack-cli

# Add sdkman for Java
brew install sdkman/tap/sdkman-cli

# Add pandoc
brew install pandoc

# Add yaml and json parser
brew install yq jq

# Add OpenTofu
brew install opentofu

# Add minikube
brew install minikube

# Add kubectl
brew install kubectl

# Add airdrop with localsend
brew install --cask localsend

# Remove outdated versions from the cellar.
brew cleanup
