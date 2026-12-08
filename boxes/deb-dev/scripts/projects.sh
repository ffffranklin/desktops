#!/bin/bash

echo "==> Installing projects..."

# Prepare ssh for github
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# Prepare to connect for github
if ssh-keygen -H -F "github.com" | grep -q 'github'
then
	echo "==> Skipping github setup"
else
	echo "==> Set up github domain"
	ssh-keyscan -H github.com >> ~/.ssh/known_hosts
	ssh -T git@github.com
fi

# Create projects dir
mkdir -p /home/vagrant/Projects

# Download desktops project from github
if [[ -d /home/vagrant/Projects/desktops ]];then
	echo "==> Desktops exists, skipping..."
else
	git clone https://github.com/ffffranklin/desktops /home/vagrant/Projects/desktops
fi