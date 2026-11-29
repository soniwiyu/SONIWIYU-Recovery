#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${1:-$ROOT/out/SONIWIYU-Recovery-mi8937.img}"
OUT="${2:-$ROOT/out/SONIWIYU-Recovery-Flashable.zip}"
STAGE="$ROOT/out/flashable-stage"

[[ -s "$IMAGE" ]] || { echo "ERROR: recovery image not found: $IMAGE" >&2; exit 1; }
command -v zip >/dev/null 2>&1 || { echo "ERROR: zip command is required." >&2; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE/META-INF/com/google/android" "$(dirname "$OUT")"
install -m 0755 "$ROOT/installer/META-INF/com/google/android/update-binary" "$STAGE/META-INF/com/google/android/update-binary"
install -m 0644 "$IMAGE" "$STAGE/recovery.img"
printf '# legacy updater script intentionally empty; update-binary handles installation\n' > "$STAGE/META-INF/com/google/android/updater-script"

rm -f "$OUT"
(
  cd "$STAGE"
  zip -q -r "$OUT" META-INF recovery.img
)
unzip -t "$OUT"
echo "Created: $OUT"
