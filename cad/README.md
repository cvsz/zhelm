# Parametric CAD

## Source and coordinate convention

`zhelm.scad` is the editable OpenSCAD industrial-design envelope and authoritative CAD source. Units are millimetres; +Z up, -Y forward, +X wearer-left.

- `view_mode="assembled"`: assembled 3D concept.
- `view_mode="exploded"`: presentation separation of the static faceplate and side/rear panels. The renderer and regression tests verify that this mode passes a non-zero `explode_amount` through each presentation component.
- `view_mode="front|rear|left|right|top|bottom"`: orthographic 2D projections exported as SVG.
- Assembled/exploded PNGs are shaded presentation previews; matching STL files are concept meshes.
- Default tessellation is 24 facets per full circle for practical preview rendering; increase with OpenSCAD `-D '$fn=48'` for higher visual detail.
- Default 220 × 285 × 285 mm values are visualization assumptions, not measured fit dimensions.
- No actuator, hinge, linkage, motor mount, latch, or pinch geometry is represented.

## Reproducible preview

With OpenSCAD and Xvfb installed for headless operation:

```sh
bash scripts/render_cad.sh
bash scripts/render_cad.sh /tmp/zhelm-review
```

The renderer creates ten exports: two STL concept meshes, two shaded PNG previews, and six orthographic SVG previews. It also writes `manifest.json` with the OpenSCAD version, source SHA-256, output sizes, and SHA-256 checksums. The default output is under the system temporary directory. The six orthographic SVG snapshots and manifest are versioned in `design/renders/`; CI uploads all ten exports plus the manifest as a seven-day artifact named with the exact commit SHA.

The 2026-12-08 merged CAD revision is `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`. Its artifact is `zhelm-cad-previews-8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c` (artifact ID `16121305843`). Artifact retention is temporary; regenerate from source for durable outputs.

## Verification limits

A successful render proves only that OpenSCAD parsed and exported these concept views. It does not prove geometry suitability, dimensions, fit, optics, ventilation, material behavior, manufacturing readiness, or safety. These are review/visualization artifacts, not manufacturing exports.

## Design limits and next gates

This is an original conceptual model, not a protected character replica, validated headform, wearable fit, optical visor, PPE, or fabrication-ready assembly. The inner frame is only a clearance visualization. The faceplate is static; the exploded view is a presentation offset, not an animation or functional mechanism.

1. Select an appropriate headform and derive measured fit requirements.
2. Review visibility, ventilation, balance, and manual removal.
3. Define revisioned module interfaces and tolerances.
4. Obtain independent design review before adding moving geometry.
5. Record OpenSCAD version, source revision, render settings, and checksums for derived exports.
