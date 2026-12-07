# Parametric CAD

`zhelm.scad` is the initial editable OpenSCAD industrial-design envelope.
- Units: millimetres; +Z up, -Y forward, +X wearer-left.
- Default 220 × 285 × 285 mm values are visualization assumptions, not measured fit dimensions.
- `explode=1` separates presentation modules; faceplate remains static.
- No actuator, hinge, linkage, motor mount, latch, or pinch geometry is represented.

Render with OpenSCAD:
```sh
openscad -o /tmp/zhelm-concept.stl cad/zhelm.scad
openscad -D 'explode=1' -o /tmp/zhelm-exploded.stl cad/zhelm.scad
```
These are disposable previews, not manufacturing exports. Record tool version, source revision, settings, and checksums before retaining derived exports.

This is an original conceptual model, not a protected character replica, validated headform, wearable fit, optical visor, PPE, or fabrication-ready assembly. The inner frame is only a clearance visualization.

Next: measured headform; visibility/ventilation review; revisioned module interfaces and tolerances; independent design review before moving geometry.
