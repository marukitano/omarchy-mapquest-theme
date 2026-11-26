#!/usr/bin/env python3
"""Install the bar layout toggle for the current Omarchy user."""

from datetime import datetime
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

SOURCE = Path(__file__).resolve().parent
TOGGLE = "maru.bar-layout-toggle"
ISLANDS = "maru.islands-v3"


def install(config_dir, stock_bar):
    config_file = config_dir / "shell.json"
    config = json.loads(config_file.read_text(encoding="utf-8"))
    bar = config["bar"]
    layout = bar["layout"]
    previous = next((entry for section in layout.values() for entry in section
                     if isinstance(entry, dict) and entry.get("id") == TOGGLE), {})
    islands = previous.get("islands", bar.get("id") == ISLANDS)
    for section in layout.values():
        section[:] = [
            entry for entry in section
            if (entry.get("id") if isinstance(entry, dict) else entry) != TOGGLE
        ]
    layout.setdefault("centerEnd", []).insert(0, {**previous, "id": TOGGLE, "islands": islands})
    bar["id"] = ISLANDS

    with tempfile.TemporaryDirectory(prefix="mapquest-bar-") as directory:
        staged = Path(directory)
        shutil.copytree(SOURCE / "plugins", staged / "plugins")
        islands = staged / "plugins" / ISLANDS
        for name in ("Bar.qml", "BarModel.js"):
            shutil.copy2(stock_bar / name, islands / name)
        subprocess.run(
            ["patch", "--batch", "--forward", "--fuzz=0", "-i",
             str(SOURCE / "islands.patch"), "Bar.qml"],
            cwd=islands, check=True,
        )
        shutil.copytree(staged / "plugins", config_dir / "plugins", dirs_exist_ok=True)

    stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    backup = config_file.with_name(f"shell.json.bak.bar-layout-{stamp}")
    shutil.copy2(config_file, backup)
    with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=config_dir,
                                     delete=False) as staged_config:
        temporary = Path(staged_config.name)
        json.dump(config, staged_config, ensure_ascii=False, indent=2)
        staged_config.write("\n")
    try:
        shutil.copymode(config_file, temporary)
        temporary.replace(config_file)
    finally:
        temporary.unlink(missing_ok=True)

    hook = config_dir / "hooks/theme-set.d/40-mapquest-bar"
    if hook.is_file():
        hook.rename(hook.with_name(f"{hook.name}.{stamp}.sample"))
    print(f"Installed bar layout toggle. Configuration backup: {backup}")


if __name__ == "__main__":
    omarchy = Path(os.environ.get("OMARCHY_PATH") or "/usr/share/omarchy")
    try:
        install(Path.home() / ".config/omarchy", omarchy / "shell/plugins/bar")
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        raise SystemExit(f"Could not install the bar layout toggle: {error}") from None
