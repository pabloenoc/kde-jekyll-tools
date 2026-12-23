# KDE Jekyll Tools

Small scripts that connect KDE Plasma to my Jekyll blog, [enocc.com](https://enocc.com). 

## Tools

| Tool | Run from | What it does |
|---|---|---|
| `new-post` | KRunner | Creates a dated post from a title and opens it in Kate |
| `new-link` | KRunner | Adds a dated link to `_data/links.yml` |
| Compress as WebP | Dolphin right-click | Makes a compressed WebP, up to 1200px wide |
| Copy Jekyll Path | Dolphin right-click | Copies a filepath, formats Markdown image tag for files in `assets/images` |

## Install

Install dependencies:

- imagemagick to resize and compress images
- wl-clipboard to read from clipboard when creating a new link
- libnotify-bin for action status notification

```
sudo apt install imagemagick wl-clipboard libnotify-bin
```

Clone the repo and then run the install script.

```
./install.sh
```

Keep the folder after installing, because the links point to it.

## How it works

- `bin/` holds the scripts, linked into `~/.local/bin` so KRunner can find them.
- `servicemenus/` holds the Dolphin right-click actions, linked into `~/.local/share/kio/servicemenus`.

## Setup notes

- The scripts expect the blog at `~/Documents/enocc.com`.
- `jekyll-path.desktop` contains the full path `/home/enoc/`.
- Copying to the clipboard needs a Wayland session.
- Tested on Debian 13 with KDE Plasma 6.3.
