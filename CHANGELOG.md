# Changelog

## Unreleased
### Added
- Versioned ZHelm orthographic CAD snapshots: six SVG views and a SHA-256 render manifest.
- CI artifact output for all ten generated CAD exports (two STL meshes, two shaded PNGs, and six SVGs) plus the manifest.

### Fixed
- Exploded presentation mode now passes an explicit non-zero offset through the faceplate, side-pod, and rear-panel modules; previous assembled/exploded PNG previews were identical.
- Headless renderer detects an unavailable `DISPLAY` rather than trusting a stale display variable.

### Existing foundation
- ZHelm project identity and full-scale original wearable-prop scope.
- Product, architecture, design, mechanical/electrical, firmware, companion, safety, threat-model, test, manufacturing, assembly, and maintenance foundations.
- Editable OpenSCAD concept envelope, reproducible headless renderer, structural validator, regression tests, and CI preview artifact upload.
- Independent manual-release, motor-isolation, and unoccupied-bench-first safety requirements.

The CAD source and preview pipeline are implemented; CI verification applies only after the corresponding workflow completes. Fit, tolerances, manufacturing geometry, electronics, firmware, companion, physical prototype, and wearable-safety validation are not complete.
