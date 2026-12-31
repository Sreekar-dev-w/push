#!/usr/bin/env bash
set -e

DEST="$HOME/.local/bin"

mkdir -p "$DEST"
install -m 755 "$(dirname "$(readlink -f "$0")")/push" "$DEST/push"

for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    touch "$rc"
    if ! grep -qF 'export PATH="$HOME/.local/bin:$PATH"' "$rc"; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$rc"
    fi
done

echo "push installed successfully."
echo "Restart your terminal or run: source ~/.zshrc"
