#!/usr/bin/env bash
set -euo pipefail

source_dir=$(cd -- "$(dirname -- "$0")" && pwd)
theme_dir="${XDG_DATA_HOME:-$HOME/.local/share}/themes/MapQuest-Nemo/gtk-3.0"
legacy_css="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-3.0/omarchy-nemo.css"

install -Dm644 -- "$source_dir/gtk.css" "$theme_dir/gtk.css"
/usr/bin/python3 -c 'from gi.repository import Gio, GLib'
omarchy hook install theme-set "$source_dir/30-mapquest-nemo-gtk"
install -Dm644 -- "$source_dir/watch-gtk-theme.py" "$HOME/.local/libexec/mapquest-watch-gtk-theme.py"
install -Dm644 -- "$source_dir/mapquest-nemo-gtk.service" \
    "${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/mapquest-nemo-gtk.service"
systemctl --user daemon-reload
systemctl --user enable mapquest-nemo-gtk.service
systemctl --user restart mapquest-nemo-gtk.service

# Keep the old import valid while retiring the startup-only Nemo stylesheet.
if [[ -s $legacy_css ]]; then
    cp -p -- "$legacy_css" "$legacy_css.bak.$(date +%s%N)"
    truncate -s 0 -- "$legacy_css"
fi

bash "$source_dir/30-mapquest-nemo-gtk" mapquest
