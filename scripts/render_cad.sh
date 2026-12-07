#!/usr/bin/env bash
set -Eeuo pipefail

readonly SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
readonly REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
readonly SOURCE="${REPO_ROOT}/cad/zhelm.scad"
readonly OUTPUT_DIR="${1:-${TMPDIR:-/tmp}/zhelm-cad-preview}"

fail() {
    printf 'ERROR: %s\n' "$*" >&2
    exit 1
}

[[ -f "$SOURCE" ]] || fail "CAD source not found: $SOURCE"
[[ -n "$OUTPUT_DIR" && "$OUTPUT_DIR" != "/" ]] || fail "Refusing unsafe output directory."
command -v openscad >/dev/null 2>&1 || fail "OpenSCAD is required; install it before rendering."

if [[ -z "${DISPLAY:-}" ]] && command -v xvfb-run >/dev/null 2>&1; then
    OPENSCAD_CMD=(xvfb-run -a openscad)
else
    OPENSCAD_CMD=(openscad)
fi

mkdir -p -- "$OUTPUT_DIR"
printf 'OpenSCAD: '
"${OPENSCAD_CMD[@]}" --version

for mode in assembled exploded; do
    printf 'Rendering %s mesh preview...\n' "$mode"
    "${OPENSCAD_CMD[@]}" -o "${OUTPUT_DIR}/zhelm-${mode}.stl" -D "view_mode=\"${mode}\"" "$SOURCE"
done

for mode in front rear left right top bottom; do
    printf 'Rendering %s orthographic SVG...\n' "$mode"
    "${OPENSCAD_CMD[@]}" -o "${OUTPUT_DIR}/zhelm-${mode}.svg" -D "view_mode=\"${mode}\"" "$SOURCE"
done

printf 'Rendered previews: %s\n' "$OUTPUT_DIR"
printf '%s\n' "NOTE: These are concept previews, not manufacturing exports or fit/safety evidence."
