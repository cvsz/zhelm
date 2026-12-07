#!/usr/bin/env python3
"""Dependency-free structural checks for ZHelm's OpenSCAD concept source."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "cad" / "zhelm.scad"
MODULES = {
    "crown_shell", "visor", "faceplate", "brow_armor", "side_pods",
    "rear_service_panel", "inner_frame_concept", "assembly",
}
PARAMETERS = {"helmet_width", "helmet_depth", "helmet_height", "explode", "view_mode"}
VALID_VIEWS = {"assembled", "exploded", "front", "rear", "left", "right", "top", "bottom"}


def strip_comments(source: str) -> str:
    return re.sub(r"//[^\n]*|/\*[\s\S]*?\*/", "", source)


def validate_source(source: str) -> list[str]:
    errors: list[str] = []
    code = strip_comments(source)
    if not code.strip():
        return ["CAD source is empty."]

    pairs = {")": "(", "]": "[", "}": "{"}
    stack: list[tuple[str, int]] = []
    for index, char in enumerate(code):
        if char in "([{":
            stack.append((char, index))
        elif char in ")]}":
            if not stack or stack[-1][0] != pairs[char]:
                errors.append(f"Unmatched delimiter {char!r} at offset {index}.")
                break
            stack.pop()
    if stack:
        errors.append(f"Unclosed delimiter {stack[-1][0]!r} at offset {stack[-1][1]}.")

    for name in sorted(MODULES):
        if not re.search(rf"\bmodule\s+{re.escape(name)}\s*\(", code):
            errors.append(f"Required module missing: {name}")
    for name in sorted(PARAMETERS):
        if not re.search(rf"(?m)^\s*{re.escape(name)}\s*=", code):
            errors.append(f"Required parameter missing: {name}")
    for view in sorted(VALID_VIEWS):
        if f'view_mode == "{view}"' not in code:
            errors.append(f"Required view mode missing: {view}")
    if "projection(cut=false)" not in code:
        errors.append("Orthographic projection support missing.")
    if not re.search(r"(?m)^\s*if\s*\(view_mode\s*==", code):
        errors.append("Top-level view_mode dispatch missing.")
    for module in ("faceplate", "side_pods", "rear_service_panel", "assembly"):
        if not re.search(rf"\\bmodule\\s+{module}\\s*\\(explode_amount\\s*=", code):
            errors.append(f"Explode parameter missing from module: {module}")
    if not re.search(r'view_mode\\s*==\\s*"exploded"\\)\\s*\\{\\s*assembly\\(explode_amount\\s*=\\s*1\\)', code):
        errors.append("Exploded view must explicitly pass a non-zero explode amount.")
    if not re.search(r'view_mode\\s*==\\s*"assembled"\\)\\s*\\{\\s*assembly\\(explode_amount\\s*=\\s*explode\\)', code):
        errors.append("Assembled view must preserve the configurable explode parameter.")
    for module in ("faceplate", "side_pods", "rear_service_panel"):
        if not re.search(rf"\\b{module}\\(explode_amount\\)", code):
            errors.append(f"Explode amount is not propagated to {module}")

    if "millimetres" not in source or "+Z up" not in source or "-Y forward" not in source:
        errors.append("Units and coordinate-system documentation must remain explicit.")
    if re.search(r"(?i)iron\s*man|stark\s*industries", source):
        errors.append("Protected character/brand references are not allowed in source.")
    return errors


def main() -> int:
    try:
        source = SOURCE.read_text(encoding="utf-8")
    except OSError as exc:
        print(f"ERROR: cannot read {SOURCE}: {exc}", file=sys.stderr)
        return 2
    errors = validate_source(source)
    if errors:
        for error in errors:
            print(f"FAIL: {error}", file=sys.stderr)
        return 1
    print("PASS: CAD source structure, view modes, and project invariants.")
    print("NOTE: OpenSCAD rendering is a separate CI check.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
