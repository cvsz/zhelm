# Requirements Traceability

This register maps product requirements to design ownership and intended verification. A row is not verified until evidence for the exact revision is recorded.

| Requirement | Design evidence | Verification evidence | Status |
|---|---|---|---|
| PR-001 Fit and removable liner | DESIGN-SPECIFICATION.md; CAD fit assembly | Headform fit/removal inspection | NOT VERIFIED |
| PR-002 Original modular shell | DESIGN-SPECIFICATION.md; CAD module interfaces | CAD review and dimensional inspection | NOT VERIFIED |
| PR-003 Visibility | Visor/optical design and fit envelope | Visibility assessment on passive prototype | NOT VERIFIED |
| PR-004 Manual removal without power | SAFETY-CASE.md; mechanical release design | Independent release test with power removed | NOT VERIFIED |
| PR-005 Independent motor isolation | Electrical architecture and schematic | Independent isolation test | NOT VERIFIED |
| PR-006 Faceplate state/fault reporting | FIRMWARE-ARCHITECTURE.md | Unit and hardware-in-loop tests | NOT VERIFIED |
| PR-007 ESP32 local diagnostics | Firmware architecture | Firmware integration tests | NOT STARTED |
| PR-008 Non-obstructive lighting | DESIGN-SPECIFICATION.md | Photometric/glare and usability assessment | NOT STARTED |
| PR-009 Companion diagnostics | COMPANION-ARCHITECTURE.md | Pairing, authorization, and disconnect tests | NOT STARTED |
| PR-011 Parametric CAD provenance | MANUFACTURING.md | Reproducible export manifest | NOT STARTED |
| PR-012 Assembly/inspection docs | ASSEMBLY.md; MAINTENANCE.md | Procedure review and inspection records | NOT STARTED |

## Evidence update procedure

Update status only with exact source revision, test procedure, environment, result, reviewer, and limitations. Never upgrade a requirement based on a render, plan, simulation, or agent assertion alone.
