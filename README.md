# omarchy-mapquest-theme
in a world full of Light Mode themes that are just white, here is a tea stained one to enjoy. 



🗺️ MapQuest
A vintage color scheme inspired by paper maps and the golden era of cartography.

🚗 The Journey Begins
MapQuest is an IDE and editor theme that evokes the distinct, slightly worn aesthetic of the paper maps we used to rely on for every adventure. It’s a tribute to the era before GPS, where folding maps and tracing routes with a finger were essential to navigation.

This theme transforms your digital workspace into a cozy, historical artifact, featuring a warm, tea-stained palette and clear, legible "ink" for a look that is both deeply nostalgic and exceptionally easy to read.

🎨 Design & Aesthetic
The Palette: Sepia and Archive Ink
The color palette is meticulously crafted to mimic the physical characteristics of a well-traveled paper map:

Background (The Paper): Features deep, muted tones of sepia, antique parchment, and faint ochre. This provides a comfortable, low-contrast canvas that is easy on the eyes for extended coding sessions.

Foreground (The Ink): Uses rich, dark colors—primarily deep mahogany and charcoal—for standard text, simulating archival ink used for cities and labels.

Syntax (The Routes): Brighter, yet still subdued, colors are reserved for syntax highlighting. These hues, like faded jade, dusty azure, and muted rose, represent the hand-drawn details, highways, and marked routes on an old map. They pop just enough to aid readability without disrupting the overall vintage atmosphere.

Key Features
Low Contrast Comfort: Designed to minimize eye strain while maintaining excellent code readability.

Historical Texture: The overall look evokes a feeling of warmth and history, making your environment feel less like a screen and more like a carefully maintained journal.

Road-Trip Ready: A sophisticated and unique alternative to high-contrast dark or sterile light themes.

<img width="1600" height="900" alt="screenshot-2025-11-11_10-12-11" src="https://github.com/user-attachments/assets/b691ab5f-e8c6-4632-af14-9acc46d69310" />


<img width="1600" height="900" alt="screenshot-2025-11-11_10-10-40" src="https://github.com/user-attachments/assets/1147b65a-c081-4fc5-81dc-4558802b5cbc" />


A huge thank you to the following:


https://github.com/tahfizhabib


https://github.com/HANCORE-linux


https://github.com/RiO7MAKK3R

## Optional Omarchy bar layout toggle

On Omarchy with the Quickshell bar (tested with 4.0.0.alpha), run this from
the theme repository on each machine:

```sh
python3 extras/bar-layout/install.py
```

The switch immediately to the right of the clock toggles between the
standard bar appearance and the MapQuest islands without reloading the
bar. It works with any theme and keeps your selection when you change themes. The installer backs up
`shell.json`, keeps your widgets and current bar selection, and disables the
older MapQuest hook that automatically switched the bar.

The islands are built by patching the installed Omarchy bar. If the patch
fails on a different Omarchy version, the installer stops before making
changes. If the running shell still displays an older copy of the widget,
run `omarchy restart shell` once.

## Optional live Nemo colors

Run `bash extras/nemo/install.sh` to make open Nemo windows follow Omarchy
theme changes. The installer adds a GTK 3 theme based on Adwaita with the
MapQuest colors scoped to Nemo windows. A theme-change hook and a user
service keep the styling active even if GTK is reset while MapQuest is selected.
The service uses Python GObject (`python-gobject` on Arch).

## MapQuest focus border

The gold-to-copper focus border is included in `colors.toml` and in the
legacy `hyprland.conf`. On current Omarchy, update the installed MapQuest
theme from this repository and reapply it. To use the 3 px border width
only with MapQuest, add [the Lua snippet](extras/focus-border/mapquest.lua)
to `~/.config/hypr/looknfeel.lua`, then run `hyprctl reload` and
`hyprctl configerrors`.

## Optional Spotify Recorder icon color

If you already have the Spotify Recorder widget installed, run
`bash extras/spotify-recorder/install-idle-color.sh`. The idle icon follows
the bar's foreground color and turns red while capturing.


## Brave browser colors on another machine

This repository sets Brave's browser chrome to the MapQuest sidebar shade. The existing MapQuest colors are `#dfc28e` for the sidebar and `#ecd3a1` for the base surface. The browser theme color is stored as RGB in `chromium.theme` as `223,194,142`.

On the other machine, clone or pull this repository, then run these commands from its root:

```sh
mkdir -p ~/.config/omarchy/themes/mapquest
cp chromium.theme ~/.config/omarchy/themes/mapquest/chromium.theme
omarchy-theme-set-browser-policy dfc28e
```

Restart Brave by opening `brave://restart`.
