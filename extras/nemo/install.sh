#!/usr/bin/env bash
set -euo pipefail

source_dir=$(cd -- "$(dirname -- "$0")" && pwd)
theme_dir="${XDG_DATA_HOME:-$HOME/.local/share}/themes/MapQuest-Nemo/gtk-3.0"
legacy_css="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-3.0/omarchy-nemo.css"

install -Dm644 -- "$source_dir/gtk.css" "$theme_dir/gtk.css"
omarchy hook install theme-set "$source_dir/30-mapquest-nemo-gtk"

# Keep the old import valid while retiring the startup-only Nemo stylesheet.
if [[ -s $legacy_css ]]; then
    cp -p -- "$legacy_css" "$legacy_css.bak.$(date +%s%N)"
    truncate -s 0 -- "$legacy_css"
fi

bash "$source_dir/30-mapquest-nemo-gtk" mapquest
