# ZHelm Engineering Progress Report

## Applied
- Full-scale original wearable-prop concept; not a protected character/film-prop replica.
- Hybrid ESP32 local-control concept with optional PC/mobile supervisory companion.
- Manual release and local motor isolation remain independent safety requirements.
- AI, voice, and remote clients cannot override local interlocks.
- Added editable OpenSCAD concept source at `cad/zhelm.scad`, CAD tool ADR 0002, static validator, and regression tests.
- Added CAD rendering guidance and updated roadmap.

## Evidence
| Area | State | Evidence / limitation |
|---|---|---|
| Repository foundation | VERIFIED | Existing foundation PR and baseline CI |
| CAD source structure | PARTIALLY VERIFIED | Static checks; OpenSCAD render not executed here |
| CAD geometry and fit | UNVERIFIED | Concept envelope only; no headform/tolerances/fit validation |
| Electronics | NOT STARTED | No schematic, BOM, or hardware |
| Firmware | NOT STARTED | No executable firmware |
| Companion | NOT STARTED | No application implementation |
| Physical prototype | NOT STARTED | No parts or physical tests |
| Independent safety review | BLOCKED | Qualified independent review not obtained |
| Powered human-worn operation | BLOCKED | Requires exact-revision independent review and explicit approval |

## Safety and scope
ZHelm is not certified PPE or protective equipment. The faceplate is static; no actuator, hinge, linkage, motor mount, or movement logic is represented. No fabrication-ready geometry or wearable-safety claim is made.

## Next gates
Measure fit against an appropriate headform; review visibility and ventilation; define module interfaces and tolerances; then independently review before detailed moving geometry. Electronics, firmware, companion, and physical validation require separate approved workstreams.
