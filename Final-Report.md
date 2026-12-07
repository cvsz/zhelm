# ZHelm Engineering Progress Report

## Applied
- Full-scale original wearable-prop concept; not a protected character/film-prop replica.
- Hybrid ESP32 local-controller direction with optional PC/mobile supervisory companion.
- Manual removal and local motor isolation remain independent safety requirements.
- AI, voice, and remote clients cannot override local interlocks.
- Added editable OpenSCAD concept source, CAD tool ADR 0002, static source validator, and regression tests.
- Added assembled/exploded 3D preview modes and six orthographic SVG projection modes.
- Added reproducible headless-capable renderer at `scripts/render_cad.sh`.
- Extended CI to install OpenSCAD/Xvfb and render all eight concept previews.
- Corrected README and design specification to distinguish implemented CAD concept source from unverified fit/manufacturing design.

## Evidence
| Area | State | Evidence / limitation |
|---|---|---|
| Repository baseline | VERIFIED | Repository validator and existing test suite passed on prior PR head |
| CAD source checks | VERIFIED | Structural validator and seven regression tests passed locally |
| OpenSCAD preview exports | PARTIALLY VERIFIED | OpenSCAD 2021.01 exported assembled/exploded STL and six orthographic SVG previews locally; exact-head CI rerun is pending |
| CAD geometry and fit | UNVERIFIED | Concept envelope only; no measured headform, fit, tolerance, or ergonomics validation |
| Electronics | NOT STARTED | No schematic, BOM, or hardware |
| Firmware | NOT STARTED | No executable firmware |
| Companion | NOT STARTED | No application implementation |
| Physical prototype | NOT STARTED | No parts or physical tests |
| Independent safety review | BLOCKED | Qualified independent review not obtained |
| Powered human-worn operation | BLOCKED | Requires exact-revision independent review and explicit approval |

## Safety and scope
ZHelm is not certified PPE or protective equipment. The faceplate is static; no actuator, hinge, linkage, motor mount, or movement logic is represented. Preview meshes and SVG projections are not manufacturing drawings or evidence of wearable safety.

## Next gates
Measure fit against an appropriate headform; review visibility and ventilation; define module interfaces and tolerances; review the orthographic views; then obtain independent review before any detailed moving geometry. Electronics, firmware, companion, and physical validation require separate approved workstreams.
