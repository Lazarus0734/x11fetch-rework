# x11fetch-rework

A lightweight Bash fetch script for X11 that prints display server and session details alongside a colorized ASCII logo in the terminal[cite: 1].

## Features

* **Display & X.Org:** Shows the active `DISPLAY` and detected X.Org version[cite: 1]
* **WM / DE:** Detects the active window manager via `_NET_WM_NAME` or falls back to `XDG_CURRENT_DESKTOP`[cite: 1]
* **Display Geometry:** Reports screen resolution, DPI, and connected monitor names[cite: 1]
* **Extensions:** Displays the total number of active X extensions[cite: 1]
* **Terminal Output:** Renders a yellow ASCII emblem next to formatted session info[cite: 1]

## Dependencies

* **Bash** (`#!/usr/bin/env bash`)[cite: 1]
* **X11 utilities:** `xdpyinfo`, `xprop`, `xrandr`, and `Xorg`[cite: 1]
* **Core utilities:** `awk`, `cut`, and `paste`[cite: 1]

## Installation

1. **Clone the repository** (or download `x11fetch.sh` directly):

   ```bash
   git clone [https://github.com/](https://github.com/)<your-username>/x11fetch.git
   cd x11fetch
   ```

2. **Make the script executable:**

   ```bash
   chmod +x x11fetch.sh
   ```

3. **Move it to a directory in your `PATH`** (such as `~/.local/bin` or `/usr/local/bin`) so you can run it from anywhere:

   ```bash
   mkdir -p ~/.local/bin
   mv x11fetch.sh ~/.local/bin/x11fetch
   ```

   *(Optional)* If `~/.local/bin` is not in your `PATH`, add this line to your `~/.bashrc` or `~/.zshrc` and reload your shell:

   ```bash
   export PATH="$HOME/.local/bin:$PATH"
   ```

## Usage

Run the script from an active X11 terminal session:

```bash
x11fetch
```
