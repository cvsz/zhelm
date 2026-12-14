# Changelog

## Unreleased
### Added
- Versioned ZHelm orthographic CAD snapshots: six SVG views and a SHA-256 render manifest.
- CI artifact output for all ten generated CAD exports (two STL meshes, two shaded PNGs, and six SVGs) plus the manifest.
- Cross-platform CI matrix (ubuntu-latest, windows-latest, macos-latest) with OpenSCAD rendering on Linux/macOS.
- `.pre-commit-config.yaml` with black, ruff, codespell, pre-commit-hooks, and local validate-repo/validate-cad hooks.
- GPG commit-signing setup and verification documentation in `CONTRIBUTING.md`; best-effort GPG signature check in CI.
- Cross-platform GitHub release workflow (`release.yml`) building and releasing CAD previews on tag push.
- Firmware scaffolding: `domain/`, `application/`, `hardware/`, `communication/`, `safety/`, `test/` layers per `docs/FIRMWARE-ARCHITECTURE.md` (no implementation claimed).
- Companion scaffolding: `desktop/`, `mobile/`, `shared/`, `test/` with safety-boundary READMEs (no implementation claimed).
- Electronics scaffolding: `architecture/`, `bom/`, `pcb/`, `schematics/`, `test-fixtures/` with mandatory-constraint READMEs (no design approved).

### Fixed
- Exploded presentation mode now passes an explicit non-zero offset through the faceplate, side-pod, and rear-panel modules; previous assembled/exploded PNG previews were identical.
- Headless renderer detects an unavailable `DISPLAY` rather than trusting a stale display variable.
- `Dockerfile`: `FROM python:3.15-alpine` (nonexistent image) → `python:3.14-slim`; `CMD` uses `python` for Windows compatibility.
- `Makefile` `deps` target: removed `shellcheck` from pip install (not a Python package); added graceful system-package-manager install with skip.
- Removed case-duplicate `docs/architecture.md`; `docs/ARCHITECTURE.md` remains the canonical architecture document.
- Shebangs in five Python scripts changed from `#!/usr/bin/env python3` to `#!/usr/bin/env python` for Windows compatibility.
- Fixed broken local links in new firmware scaffolding READMEs.

### Existing foundation
- ZHelm project identity and full-scale original wearable-prop scope.
- Product, architecture, design, mechanical/electrical, firmware, companion, safety, threat-model, test, manufacturing, assembly, and maintenance foundations.
- Editable OpenSCAD concept envelope, reproducible headless renderer, structural validator, regression tests, and CI preview artifact upload.
- Independent manual-release, motor-isolation, and unoccupied-bench-first safety requirements.

The CAD source and preview pipeline are implemented; CI verification applies only after the corresponding workflow completes. Fit, tolerances, manufacturing geometry, electronics, firmware, companion, physical prototype, and wearable-safety validation are not complete. Powered movement remains BLOCKED pending independent mechanical/electrical review and explicit operator approval.

### Existing foundation
- ZHelm project identity and full-scale original wearable-prop scope.
- Product, architecture, design, mechanical/electrical, firmware, companion, safety, threat-model, test, manufacturing, assembly, and maintenance foundations.
- Editable OpenSCAD concept envelope, reproducible headless renderer, structural validator, regression tests, and CI preview artifact upload.
- Independent manual-release, motor-isolation, and unoccupied-bench-first safety requirements.

The CAD source and preview pipeline are implemented; CI verification applies only after the corresponding workflow completes. Fit, tolerances, manufacturing geometry, electronics, firmware, companion, physical prototype, and wearable-safety validation are not complete.
