"""Keep MapQuest's Nemo styling selected while MapQuest is active."""

import os
from pathlib import Path

from gi.repository import Gio, GLib


state_home = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state")
current = state_home / "omarchy/current/theme.name"
settings = Gio.Settings.new("org.gnome.desktop.interface")


def apply(*_args):
    try:
        active = current.read_text().strip()
    except FileNotFoundError:
        return
    if active == "mapquest" and settings.get_string("gtk-theme") != "MapQuest-Nemo":
        settings.set_string("gtk-theme", "MapQuest-Nemo")


monitor = Gio.File.new_for_path(str(current)).monitor_file(Gio.FileMonitorFlags.NONE, None)
monitor.connect("changed", apply)
settings.connect("changed::gtk-theme", apply)
apply()
GLib.MainLoop().run()
