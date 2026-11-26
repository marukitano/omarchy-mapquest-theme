#!/usr/bin/env bash
set -euo pipefail

widget="$HOME/.config/omarchy/plugins/maru.spotify-recorder/BarWidget.qml"
if [[ ! -f $widget ]]; then
    printf 'Install the Spotify Recorder widget first.\n' >&2
    exit 1
fi

python3 - "$widget" <<'PY'
from datetime import datetime
from pathlib import Path
import re
import shutil
import sys
import tempfile

path = Path(sys.argv[1])
source = path.read_text(encoding="utf-8")
current = ('color: root.capturing ? root.recordColor\n'
           '            : (root.bar ? root.bar.barForeground : Commons.Color.foreground)')
if current in source:
    print("The Recorder idle icon already follows the bar theme.")
    raise SystemExit(0)

updated, count = re.subn(
    r'color: root\.capturing \? root\.recordColor\s*:\s*"#ffffff"(?=\s*\n)',
    current, source,
)
if count != 1:
    raise SystemExit("Recorder icon code differs from the supported version.")

stamp = datetime.now().strftime("%Y%m%d-%H%M%S-%f")
shutil.copy2(path, path.with_suffix(f".qml.bak.{stamp}"))
with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent,
                                 delete=False) as staged:
    temporary = Path(staged.name)
    staged.write(updated)
try:
    shutil.copymode(path, temporary)
    temporary.replace(path)
finally:
    temporary.unlink(missing_ok=True)
print("Updated the Recorder idle icon to follow the bar theme.")
PY
