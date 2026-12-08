# Requirements Traceability

This register maps product requirements to design ownership and intended verification. A row is not VERIFIED until evidence for the exact revision is recorded. Software/export evidence does not satisfy physical safety requirements.

| Requirement | Design evidence | Verification evidence | Status |
|---|---|---|---|
| PR-001 Fit and removable liner | DESIGN-SPECIFICATION.md; future CAD fit assembly | Headform fit/removal inspection | NOT VERIFIED |
| PR-002 Original modular shell | DESIGN-SPECIFICATION.md; current CAD envelope | CAD review and dimensional inspection | PARTIALLY VERIFIED — concept envelope only; dimensions/interfaces not validated |
| PR-003 Visibility | Future visor/optical design and fit envelope | Visibility assessment on passive prototype | NOT VERIFIED |
| PR-004 Manual removal without power | SAFETY-CASE.md; future mechanical release design | Independent release test with power removed | NOT VERIFIED |
| PR-005 Independent motor isolation | Future electrical architecture and schematic | Independent isolation test | NOT VERIFIED |
| PR-006 Faceplate state/fault reporting | Future FIRMWARE-ARCHITECTURE.md implementation | Unit and hardware-in-loop tests | NOT STARTED |
| PR-007 ESP32 local diagnostics | Future firmware architecture | Firmware integration tests | NOT STARTED |
| PR-008 Non-obstructive lighting | DESIGN-SPECIFICATION.md | Photometric/glare and usability assessment | NOT STARTED |
| PR-009 Companion diagnostics | COMPANION-ARCHITECTURE.md | Pairing, authorization, and disconnect tests | NOT STARTED |
| PR-011 Parametric CAD provenance | cad/zhelm.scad; MANUFACTURING.md; design/renders/manifest.json | Reproducible OpenSCAD export and SHA-256 manifest | PARTIALLY VERIFIED — concept exports and provenance verified; manufacturing outputs not approved |
| PR-012 Assembly/inspection docs | ASSEMBLY.md; MAINTENANCE.md | Procedure review and physical inspection records | NOT VERIFIED |

## Current CAD evidence

The merged CAD preview revision is `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`. The source validator, nine CAD regression tests, OpenSCAD 2021.01 export workflow, six SVG projections, and manifest were verified for the PR head. The merge commit's repository-baseline and CodeQL check runs completed successfully. See [Final-Report.md](../Final-Report.md) for exact run/artifact identifiers.

## Evidence update procedure

Update status only with exact source revision, test procedure, environment, result, reviewer, and limitations. Never upgrade a requirement based on a render, plan, simulation, or agent assertion alone. Reassess affected rows when CAD, fit, visor, release, electrical, firmware, or manufacturing design changes.
