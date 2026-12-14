#!/usr/bin/env bash
set -Eeuo pipefail

readonly SCRIPT_DIR
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly REPO_ROOT
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly SOURCE="${REPO_ROOT}/cad/zhelm.scad"
readonly OUTPUT_DIR="${1:-${TMPDIR:-/tmp}/zhelm-cad-preview}"

fail() {
    printf 'ERROR: %s\n' "$*" >&2
    exit 1
}

[[ -f "$SOURCE" ]] || fail "CAD source not found: $SOURCE"
[[ -n "$OUTPUT_DIR" && "$OUTPUT_DIR" != "/" ]] || fail "Refusing unsafe output directory."
command -v openscad >/dev/null 2>&1 || fail "OpenSCAD is required; install it before rendering."
command -v python3 >/dev/null 2>&1 || fail "Python 3 is required to write the render manifest."

if command -v xvfb-run >/dev/null 2>&1 && {
    [[ -z "${DISPLAY:-}" ]] || ! command -v xdpyinfo >/dev/null 2>&1 || ! xdpyinfo >/dev/null 2>&1;
}; then
    OPENSCAD_CMD=(xvfb-run -a openscad)
else
    OPENSCAD_CMD=(openscad)
fi

mkdir -p -- "$OUTPUT_DIR"
readonly OPENSCAD_VERSION
OPENSCAD_VERSION="$("${OPENSCAD_CMD[@]}" --version 2>&1 | tail -n 1)"
printf 'OpenSCAD: %s\n' "$OPENSCAD_VERSION"

for mode in assembled exploded; do
    printf 'Rendering %s STL concept mesh...\n' "$mode"
    "${OPENSCAD_CMD[@]}" -o "${OUTPUT_DIR}/zhelm-${mode}.stl" -D "view_mode=\"$mode\"" "$SOURCE"

    printf 'Rendering %s PNG presentation preview...\n' "$mode"
    "${OPENSCAD_CMD[@]}" --imgsize=1600,1200 --viewall --autocenter --projection=o \
        --colorscheme=Tomorrow -o "${OUTPUT_DIR}/zhelm-${mode}.png" \
        -D "view_mode=\"$mode\"" "$SOURCE"
done

for mode in front rear left right top bottom; do
    printf 'Rendering %s orthographic SVG...\n' "$mode"
    "${OPENSCAD_CMD[@]}" -o "${OUTPUT_DIR}/zhelm-${mode}.svg" -D "view_mode=\"$mode\"" "$SOURCE"
done

python3 - "$SOURCE" "$OUTPUT_DIR" "$OPENSCAD_VERSION" "${GITHUB_SHA:-working-tree}" <<'PY'
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

source = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()
openscad_version = sys.argv[3]
source_revision = sys.argv[4]
expected = {
    *(f"zhelm-{mode}.stl" for mode in ("assembled", "exploded")),
    *(f"zhelm-{mode}.png" for mode in ("assembled", "exploded")),
    *(f"zhelm-{mode}.svg" for mode in ("front", "rear", "left", "right", "top", "bottom")),
}
missing = sorted(name for name in expected if not (out / name).is_file() or (out / name).stat().st_size == 0)
if missing:
    raise SystemExit(f"Missing or empty CAD exports: {', '.join(missing)}")

def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

manifest = {
    "schema_version": 1,
    "source_revision": source_revision,
    "source_file": "cad/zhelm.scad",
    "source_sha256": sha256(source),
    "generator": "OpenSCAD",
    "generator_version": openscad_version,
    "renderer_script": "scripts/render_cad.sh",
    "units": "millimetres",
    "tessellation_facets": 24,
    "views": ["assembled", "exploded", "front", "rear", "left", "right", "top", "bottom"],
    "outputs": {
        name: {"size_bytes": (out / name).stat().st_size, "sha256": sha256(out / name)}
        for name in sorted(expected)
    },
    "limitations": [
        "Industrial-design concept only; not a fit model or fabrication drawing.",
        "No actuator, hinge, linkage, motor mount, latch, or powered movement is represented.",
        "Not certified PPE and not evidence of fit, optical performance, or physical safety.",
    ],
}
(out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
print(f"Wrote render manifest: {out / 'manifest.json'}")
PY

printf 'Rendered 10 CAD previews plus manifest: %s\n' "$OUTPUT_DIR"
printf '%s\n' "NOTE: Exports are concept previews, not manufacturing files or fit/safety evidence."
