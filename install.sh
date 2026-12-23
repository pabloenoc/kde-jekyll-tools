#!/bin/bash
# Links everything in this repo to where KDE looks for it
repo="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.local/bin ~/.local/share/kio/servicemenus
chmod +x "$repo"/bin/* "$repo"/servicemenus/*.desktop

ln -sf "$repo"/bin/* ~/.local/bin/
ln -sf "$repo"/servicemenus/*.desktop ~/.local/share/kio/servicemenus/

echo "Installed."
