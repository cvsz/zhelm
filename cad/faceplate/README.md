# CAD: Faceplate Module

**Status: NOT STARTED — pending safety review.**

No parametric CAD source exists for the faceplate module in this directory. The current `cad/zhelm.scad` contains only a static conceptual faceplate with no hinge, motor, linkage, or pinch geometry. Per `docs/MECHANICAL-ENGINEERING.md`, faceplate design requires exact motion geometry, actuator selection, independent manual release, independent local motor isolation, no automatic closure while worn, position plausibility/travel monitoring, obstruction inhibit, bounded activation and timeout, and no remote override. Implementation requires:

1. Reviewed mechanical linkage and actuator design (ADR required).
2. Approved faceplate CAD with tolerances and clearances.
3. Independent mechanical/electrical safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until approved faceplate CAD is added. Do not treat the empty directory or this README as an approved design.
