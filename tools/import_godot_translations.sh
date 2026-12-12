#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-prototypes/godot_android}"
PROJECT_FILE="$PROJECT_DIR/project.godot"
GDEXTENSION_FILE="$PROJECT_DIR/addons/zylann.voxel/voxel.gdextension"
DISABLED_EXTENSION="$GDEXTENSION_FILE.ci-disabled"
PROJECT_BACKUP="$(mktemp)"

if [[ ! -f "$PROJECT_FILE" ]]; then
  echo "ERROR: project.godot not found at $PROJECT_FILE" >&2
  exit 2
fi
if [[ ! -f "$GDEXTENSION_FILE" ]]; then
  echo "ERROR: Voxel Tools GDExtension not found at $GDEXTENSION_FILE" >&2
  exit 2
fi

cp "$PROJECT_FILE" "$PROJECT_BACKUP"

restore_project_state() {
  cp "$PROJECT_BACKUP" "$PROJECT_FILE"
  if [[ -f "$DISABLED_EXTENSION" ]]; then
    mv "$DISABLED_EXTENSION" "$GDEXTENSION_FILE"
  fi
  rm -f "$PROJECT_BACKUP"
}
trap restore_project_state EXIT

# On a clean checkout the generated .translation imports do not exist yet.
# Remove only the locale resource references during the import pass to avoid
# loading missing generated resources while the editor scans the project.
python - "$PROJECT_FILE" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
output = []
skip = False
for line in lines:
    stripped = line.strip()
    if stripped.startswith("[") and stripped.endswith("]"):
        skip = stripped == "[internationalization]"
        if not skip:
            output.append(line)
        continue
    if not skip:
        output.append(line)
path.write_text("".join(output), encoding="utf-8")
PY

# Voxel Tools is only needed by runtime/editor tests, not by the core CSV
# translation importer. Disabling its editor library avoids an upstream
# native-extension unload crash observed on Godot editor shutdown in CI.
mv "$GDEXTENSION_FILE" "$DISABLED_EXTENSION"

godot --headless --editor --path "$PROJECT_DIR" --import --quit

# The trap restores both the original project.godot and the GDExtension.
