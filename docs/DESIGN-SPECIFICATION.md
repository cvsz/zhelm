# Original Design Specification

## Visual intent
Create a distinct futuristic armored-helmet silhouette using original brow, cheek, jaw, crown, and panel proportions. Do not reproduce a protected character likeness, film-prop geometry, logo, or proprietary scan.

## Initial parametric concept
The editable concept source is `cad/zhelm.scad`, authored in OpenSCAD under ADR 0002. It defines visual envelopes for crown, brow, static faceplate, visor placeholder, side pods, rear service panel, lower trim, and an inner clearance visualization. It is not a manufacturing design.

Default dimensions (220 × 285 × 285 mm) are visualization assumptions only, not measured fit dimensions, tolerance stack, or validated ergonomic envelope. Units are millimetres; coordinate system is +Z up, -Y forward, +X wearer-left. Default tessellation is preview-oriented and may be increased for visual review.

## Views and exports
`view_mode` supports assembled and exploded 3D concept meshes plus front, rear, left, right, top, and bottom orthographic SVG projections. `scripts/render_cad.sh` renders all eight preview outputs. These exports are visualization artifacts only, not dimensioned engineering drawings or fabrication data.

The current faceplate is static. No actuator, hinge, linkage, motor mount, latch, or pinch geometry is modelled. The inner frame is a clearance visualization only.

## Modules
M01 crown/main shell; M02 brow; M03 left/right side shells; M04 static faceplate; M05 visor placeholder; M06 inner clearance frame; M07 rear service panel; M08 liner (not modelled); M09 electronics enclosure (not modelled); M10 lighting (not modelled); M11 cable guides (not modelled); M12 mounting interfaces (not modelled).

## Ergonomics
Define fit using appropriate headform references. Validate visibility, ventilation, hearing, balance, pressure, don/doff, and manual removal. Renders do not establish fit or comfort.

## Materials and CAD
Record datasheets, skin-contact suitability, heat, flammability, print anisotropy, cleaning, and repair considerations. Use stable origins, revisioned interfaces, documented tolerances, and native editable source. STEP/STL/3MF engineering exports remain blocked until measured dimensions, design review, and provenance records exist.

## Asset provenance
Record source/license for textures, fonts, reference images, CAD libraries, and purchased assets. Do not use copyrighted character assets or scans as replication geometry.
