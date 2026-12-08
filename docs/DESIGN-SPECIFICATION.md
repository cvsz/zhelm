# Original Design Specification

## Visual intent

Create a distinct futuristic helmet silhouette using original brow, cheek, jaw, crown, and panel proportions. Do not reproduce a protected character likeness, film-prop geometry, logo, or proprietary scan.

## Initial parametric concept

The editable concept source is `cad/zhelm.scad`, authored in OpenSCAD under ADR 0002. It defines visual envelopes for crown, brow, static faceplate, visor placeholder, side pods, rear service panel, lower trim, and an inner clearance visualization. It is not a manufacturing design.

Default dimensions (220 × 285 × 285 mm) are visualization assumptions only, not measured fit dimensions, tolerance stack, or validated ergonomic envelope. Units are millimetres; coordinate system is +Z up, -Y forward, +X wearer-left. Default tessellation is preview-oriented and may be increased for visual review.

## Views and exports

The source supports assembled and exploded 3D concept modes plus front, rear, left, right, top, and bottom orthographic SVG projections. The renderer produces ten outputs: assembled/exploded STL concept meshes, assembled/exploded shaded PNG previews, and six orthographic SVGs. A SHA-256 manifest records source hash, OpenSCAD version, output sizes, and output checksums.

The exploded view is a presentation offset only. It does not represent an articulated or powered mechanism. These exports are visualization artifacts, not dimensioned engineering drawings, fabrication data, or evidence of fit/safety.

The 2026-12-08 merge revision is `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`; see [design preview provenance](../design/README.md) and [Final-Report.md](../Final-Report.md).

## Current modeled modules

M01 crown/main shell; M02 brow; M03 left/right side shells; M04 static faceplate; M05 visor placeholder; M06 inner clearance frame; M07 rear service panel. M08 liner, M09 electronics enclosure, M10 lighting, M11 cable guides, and M12 mounting interfaces are not modelled.

## Ergonomics

Define fit using appropriate headform references. Validate visibility, ventilation, hearing, balance, pressure, don/doff, and manual removal. Renders do not establish fit or comfort.

## Materials and CAD

Record datasheets, skin-contact suitability, heat, flammability, print anisotropy, cleaning, and repair considerations. Use stable origins, revisioned interfaces, documented tolerances, and native editable source. STEP/STL/3MF engineering exports remain concept-only until measured dimensions, design review, and provenance records exist.

## Asset provenance

Record source/license for textures, fonts, reference images, CAD libraries, and purchased assets. Do not use copyrighted character assets or scans as replication geometry.
