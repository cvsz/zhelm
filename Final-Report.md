# ZHelm Engineering Progress Report

## Applied
- Full-scale original wearable-prop concept; not a protected character/film-prop replica.
- Hybrid ESP32 local-controller direction with optional PC/mobile supervisory companion.
- Manual removal and local motor isolation remain independent safety requirements.
- AI, voice, and remote clients cannot override local interlocks.
- Added editable OpenSCAD concept source, CAD tool ADR 0002, static source validator, and seven regression tests.
- Added assembled/exploded 3D preview modes and six orthographic SVG projection modes.
- Added reproducible headless-capable renderer at `scripts/render_cad.sh`.
- Extended CI to install OpenSCAD/Xvfb, render all eight concept previews, and retain them as a seven-day Actions artifact.
- Updated README, ABOUT, CHANGELOG, startup guide, design specification, CAD instructions, roadmap, and PR evidence.

## Exact-head verification

Implementation and documentation head verified: `5e35f88acbf8c208eb0c8dae87ec5545d3553f9a`

| Check | State | Evidence |
|---|---|---|
| Repository structure, links, syntax, secret checks | VERIFIED | CI run 47893706375 |
| Existing repository tests | VERIFIED | CI run 47893706375 |
| CAD structural validator | VERIFIED | CI run 47893706375 |
| Seven CAD regression tests | VERIFIED | CI run 47893706375 |
| OpenSCAD rendering (2 STL + 6 SVG) | VERIFIED | CI run 47893706375, OpenSCAD 2021.01 |
| CAD preview artifact upload | VERIFIED | Artifact `zhelm-cad-previews-949201e56f9571f51d47bee5662571f50a014a11`, 7-day retention |
| Dependency Review | VERIFIED | Run 47893706366 |
| CodeQL | VERIFIED | Run 47893706050 |
| Independent human review | BLOCKED | No eligible independent reviewer is configured/available; `policedbc` request was rejected because the account is not a repository collaborator |

This report revision is documentation-only; all implementation files are unchanged from the verified head above.

## Engineering status

| Area | State | Evidence / limitation |
|---|---|---|
| Parametric concept source and preview exports | VERIFIED | CI parses and exports concept previews; not manufacturing geometry |
| CAD geometry, fit, tolerances, optics, ventilation | UNVERIFIED | No measured headform or ergonomic/engineering validation |
| Electronics | NOT STARTED | No schematic, BOM, or hardware |
| Firmware | NOT STARTED | No executable firmware |
| Companion | NOT STARTED | No application implementation |
| Physical prototype | NOT STARTED | No parts or physical tests |
| Independent mechanical/electrical safety review | BLOCKED | Qualified independent review not obtained |
| Powered human-worn operation | BLOCKED | Requires exact-revision independent review and explicit approval |

## Safety and scope
ZHelm is not certified PPE or protective equipment. The faceplate is static; no actuator, hinge, linkage, motor mount, or movement logic is represented. Preview meshes and SVG projections are visualization artifacts, not manufacturing drawings or evidence of wearable safety.

## Next gates
Review the eight CAD previews; establish a measured headform and fit envelope; review visibility, ventilation, balance, and manual removal; define module interfaces and tolerances; then obtain independent review before any moving geometry. Electronics, firmware, companion, and physical validation remain separate gated workstreams.
