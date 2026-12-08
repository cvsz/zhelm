# Changelog

## 2026-12-08 — CAD preview regeneration

### Added
- Six versioned orthographic SVG snapshots and a SHA-256 render manifest under `design/renders/`.
- CI artifact containing all ten generated CAD exports: assembled/exploded STL concept meshes, assembled/exploded shaded PNG previews, six orthographic SVGs, and the manifest.
- Exact source revision, OpenSCAD version, output sizes, and SHA-256 checksums in the render manifest.

### Fixed
- Exploded presentation mode now passes an explicit non-zero `explode_amount` through the faceplate, side-pod, and rear-panel modules. The prior assembled/exploded PNG previews were byte-identical.
- Headless renderer detects an unavailable `DISPLAY` rather than trusting a stale display variable.
- CAD regression checks verify explicit explode-offset propagation.

### Verification
- PR #6 merged into `main` at `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`.
- Merge-commit checks `repository-baseline` and `Analyze GitHub Actions`: completed successfully.
- CI CAD validator and nine CAD regression tests: passed on the PR head; merge-commit CI reran the repository baseline.
- CI artifact for the merge commit: `zhelm-cad-previews-8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`.

## Project foundation
- Original ZHelm wearable-prop scope and product/architecture/design/safety foundations.
- Editable OpenSCAD concept envelope, headless renderer, structural validator, regression tests, and CI preview artifact workflow.
- Independent manual-release, local motor-isolation, and unoccupied-bench-first requirements.

CAD source and preview generation are implemented. Fit, tolerances, manufacturing geometry, optical/ventilation performance, electronics, firmware, companion software, physical prototype, and wearable-safety validation are not complete.
