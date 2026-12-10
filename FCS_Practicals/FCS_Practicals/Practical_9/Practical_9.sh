#!/bin/bash
# Practical 9: GitHub repository and remote synchronisation
#
# For GitHub: create an EMPTY repository 'github-sync-demo' on github.com
# and set REMOTE to its URL, e.g.
#   REMOTE=https://github.com/<username>/github-sync-demo.git
# (enter your Personal Access Token when asked for a password).
#
# For an offline demo, a local bare repository is used as 'origin'.

mkdir -p ~/remote
git init --bare ~/remote/github-sync-demo.git
REMOTE=~/remote/github-sync-demo.git

# Local repository
mkdir ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin "$REMOTE"
git remote -v
git push -u origin main

# Clone, change and push from the clone
cd ~
git clone "$REMOTE" cloned_project
cd ~/cloned_project
git log --oneline
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Pull into the original
cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
