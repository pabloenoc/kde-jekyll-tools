#!/bin/bash
# Links everything in this repo to where KDE looks for it
repo="$(cd "$(dirname "$0")" && pwd)"
bin_dir="$HOME/.local/bin"
menu_dir="$HOME/.local/share/kio/servicemenus"
count=0

mkdir -p "$bin_dir" "$menu_dir"

echo "Commands (run from KRunner or a terminal):"
for file in "$repo"/bin/*; do
  chmod +x "$file"
  if ln -sf "$file" "$bin_dir/"; then
    echo "  - $(basename "$file")"
    count=$((count + 1))
  else
    echo "  - FAILED: $(basename "$file")"
  fi
done

echo
echo "Dolphin right-click actions:"
for file in "$repo"/servicemenus/*.desktop; do
  chmod +x "$file"
  name="$(grep -m1 '^Name=' "$file" | cut -d= -f2-)"
  if ln -sf "$file" "$menu_dir/"; then
    echo "  - $name ($(basename "$file"))"
    count=$((count + 1))
  else
    echo "  - FAILED: $(basename "$file")"
  fi
done

echo
echo "Done. $count tools active."
