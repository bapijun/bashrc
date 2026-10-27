#!/usr/bin/env bash
#
# mac.sh - install macOS (zsh) config into $HOME
#   ~/.zshrc   <- mac/.zshrc
#   ~/.zshrc.d <- mac/.zshrc.d
#
set -euo pipefail

cd "$(dirname "$0")/mac"

ts=$(date +%Y%m%d%H%M%S)

if [ -f "$HOME/.zshrc" ]; then
    cp -a "$HOME/.zshrc" "$HOME/.zshrc.bak.$ts"
    echo "Backed up ~/.zshrc -> ~/.zshrc.bak.$ts"
fi

if [ -d "$HOME/.zshrc.d" ]; then
    cp -a "$HOME/.zshrc.d" "$HOME/.zshrc.d.bak.$ts"
    echo "Backed up ~/.zshrc.d -> ~/.zshrc.d.bak.$ts"
    rm -rf "$HOME/.zshrc.d"
fi

cp -a .zshrc "$HOME/.zshrc"
cp -a .zshrc.d "$HOME/.zshrc.d"

echo "Installed ~/.zshrc and ~/.zshrc.d"
echo "Open a new terminal, or run in zsh: source ~/.zshrc"
