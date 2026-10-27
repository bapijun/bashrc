#!/usr/bin/env bash
#
# linux.sh - install Linux (bash) config into $HOME
#   ~/.bashrc <- linux/.bashrc
#   ~/.shells <- linux/.shells
#
set -euo pipefail

cd "$(dirname "$0")/linux"

ts=$(date +%Y%m%d%H%M%S)

if [ -f "$HOME/.bashrc" ]; then
    cp -a "$HOME/.bashrc" "$HOME/.bashrc.bak.$ts"
    echo "Backed up ~/.bashrc -> ~/.bashrc.bak.$ts"
fi

if [ -d "$HOME/.shells" ]; then
    cp -a "$HOME/.shells" "$HOME/.shells.bak.$ts"
    echo "Backed up ~/.shells -> ~/.shells.bak.$ts"
    rm -rf "$HOME/.shells"
fi

cp -a .bashrc "$HOME/.bashrc"
cp -a .shells "$HOME/.shells"

echo "Installed ~/.bashrc and ~/.shells"
echo "Open a new shell, or run: source ~/.bashrc"
