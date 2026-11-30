#!/bin/bash

set -e

cd "$(dirname "${BASH_SOURCE}")";

function doIt() {
	rsync --exclude ".git/" --exclude "to-be-ported" --exclude ".DS_Store" --exclude "bootstrap.sh" \
		--exclude "README.md" --exclude "LICENSE-MIT.txt" -avh --no-perms . ~;

	[ ! -d ~/.vim ] && mkdir -p ~/.vim
	[ ! -d ~/.vim/swaps ] && mkdir -p ~/.vim/swaps
	[ ! -d ~/.vim/backups ] && mkdir -p ~/.vim/backups
	[ ! -d ~/.vim/undo ] && mkdir -p ~/.vim/undo

	source ~/.bash_profile;
}

if [ "$1" == "--force" -o "$1" == "-f" ]; then
	doIt;
else
	read -p "This may overwrite existing files in your home directory. Are you sure? (y/n) " -n 1;
	echo "";
	if [[ $REPLY =~ ^[Yy]$ ]]; then
		doIt;
	fi;
fi;
unset doIt;
