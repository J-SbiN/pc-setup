#!/usr/bin/env bash

# 1- generate key-pair
# 2- install git and github CLI
# 3- pass ssh key to github account
# 4- clone the pc-setup repo


SSH_FILE="${HOME}/.ssh/pc-setup_github_ed25519"

ssh-keygen -f "${SSH_FILE}" -t "ed25519" -N ""

(type -p wget >/dev/null || (sudo apt update && sudo apt install wget -y)) \
	&& sudo mkdir -p -m 755 /etc/apt/keyrings \
	&& out=$(mktemp) && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
	&& cat $out | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
	&& sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
	&& sudo mkdir -p -m 755 /etc/apt/sources.list.d \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
	&& sudo apt update \
	&& sudo apt install git gh -y

gh ssh-key add "${SSH_FILE}.pub"  --title "pc-setup_github_${HOST}" --type "authentication"  \
	||  gh auth login --web --git-protocol "ssh"

git clone git@github.com:J-SbiN/pc-setup.git
