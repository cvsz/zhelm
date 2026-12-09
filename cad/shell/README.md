# CAD: Shell Module

**Status: NOT STARTED — pending safety review.**

No separate parametric CAD source exists for the shell module in this directory. The crown shell is defined in `cad/zhelm.scad` as a visual envelope only, not a fit model or fabrication drawing. Per `docs/DESIGN-SPECIFICATION.md`, shell design requires material datasheets, skin-contact suitability, heat, flammability, print anisotropy, cleaning, and repair considerations. Implementation requires:

1. Reviewed shell geometry and material selection.
2. Approved shell CAD with tolerances and engineering exports.
3. Independent mechanical review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until approved shell CAD is added. Do not treat the empty directory or this README as an approved design.
