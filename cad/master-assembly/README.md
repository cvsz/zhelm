# CAD: Master Assembly

**Status: NOT STARTED — pending safety review.**

No parametric CAD master assembly exists in this directory. The current `cad/zhelm.scad` contains an `assembly()` module with static visual components only. Per `docs/DESIGN-SPECIFICATION.md`, module interfaces M01–M12 are partially not modelled (M08 liner, M09 electronics enclosure, M10 lighting, M11 cable guides, M12 mounting interfaces). Master assembly requires revisioned interfaces, tolerances, clearances, and traceable STEP/STL/3MF exports. Implementation requires:

1. Measured dimensions and module interface definitions.
2. Approved master assembly CAD.
3. Independent mechanical review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until approved master assembly CAD is added. Do not treat the empty directory or this README as an approved design.
