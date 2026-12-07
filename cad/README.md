# Parametric CAD

## Source and views

`zhelm.scad` is the editable OpenSCAD industrial-design envelope. Units are millimetres; +Z up, -Y forward, +X wearer-left.

- `view_mode="assembled"`: assembled 3D concept.
- `view_mode="exploded"`: presentation separation of the static faceplate and side/rear panels.
- `view_mode="front|rear|left|right|top|bottom"`: orthographic 2D projection for SVG preview.
- Default tessellation is 24 facets per full circle for practical preview rendering; increase with OpenSCAD `-D '$fn=48'` for higher visual detail.\n- Default 220 × 285 × 285 mm values are visualization assumptions, not measured fit dimensions.
- No actuator, hinge, linkage, motor mount, latch, or pinch geometry is represented.

## Reproducible preview

With OpenSCAD installed:

```sh
bash scripts/render_cad.sh
bash scripts/render_cad.sh /tmp/zhelm-review
```

The script writes two STL concept previews and six orthographic SVG previews. Default output is under the system temporary directory. CI retains the eight generated preview files as a seven-day Actions artifact named with the exact commit SHA. These are disposable visualization artifacts, not manufacturing exports. Record tool version, source revision, settings, and checksums before retaining derived exports.

CI runs the same renderer on every pull request. A successful render proves only that OpenSCAD parsed and exported these concept views; it does not prove geometry suitability, dimensions, fit, optical performance, or safety.

## Design limits

This is an original conceptual model, not a protected character replica, validated headform, wearable fit, optical visor, PPE, or fabrication-ready assembly. The inner frame is only a clearance visualization.

## Next CAD gates

1. Select an appropriate headform and derive measured fit requirements.
2. Review visibility, ventilation, balance, and manual removal.
3. Define revisioned module interfaces and tolerances.
4. Obtain independent design review before adding moving geometry.
5. Record OpenSCAD version, source revision, render settings, and checksums for derived exports.
