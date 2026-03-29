# marmelade-arx-290326
crux-sigil-27036 | [Arch@KDE]$> Marmelade !?

> A lightweight, terminal-based shortcut launcher for your favorite apps and websites.

Marmelade is a simple, fast, and customizable tool that lets you open apps or web services directly from your terminal. Perfect for people who love efficiency, music, and browsing without leaving the command line.

---

## Features

- Open apps and websites quickly using short keys.
- Configurable via a simple `.conf` file.
- Automatically keeps your shortcuts updated.
- Includes a fun, minimal terminal progress bar when launching shortcuts.
- Dependency checks to ensure everything works out-of-the-box.

---

## Installation

1. Clone the repository:

```bash
git clone https://github.com/XAVI-XIV/marmelade-arx-290326.git
cd marmelade-arx-290326
```

## Usage
Open a shortcut
```
marmelade -o <key>
```
Examples:
```
marmelade -o yt    # Open YouTube
marmelade -o git   # Open GitHub
marmelade -o sp    # Open Spotify
```
List available shortcuts:
```
marmelade -l
```
Refresh Marmelade
```
marmelade -r
```
Help
```
marmelade -h
```

Configuration

Your shortcuts are stored in:
```
~/.config/marmelade/config.conf
```
Each line is a key-value pair:
```
yt=https://youtube.com
git=https://github.com
deep=https://chat.deepseek.com
```
Add new shortcuts by editing this file.
Marmelade automatically refreshes your config when running -r.

Dependencies
Linux-based system
bash shell
xdg-open (for opening URLs)
flatpak (for Spotify, optional)
