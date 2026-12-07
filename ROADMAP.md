# ZHelm Roadmap

Checked items mean decisions/documentation or source scaffolding only, not physical prototype completion.

## M0 — Foundation
- [x] Full-scale wearable-prop scope
- [x] Original design direction
- [x] Motorized faceplate prototype concept (static visual model only)
- [x] ESP32 + PC/mobile hybrid supervisory topology
- [x] Safety boundary and invariants documented
- [x] Requirement traceability and initial risk register

## M1 — Industrial design
- [x] Original identity and initial design language
- [x] Parametric concept envelope and assembled/exploded preview modes\n- [x] Six orthographic SVG preview modes and reproducible renderer source
- [ ] Front/rear/left/right/top/bottom reviewed orthographic views
- [ ] Fit, visibility, service-access envelope
- [ ] Asset originality/provenance review

## M2 — Parametric CAD
- [x] Select initial concept CAD tool via ADR (OpenSCAD)
- [x] Initial modular envelope source
- [ ] Headform-based fit geometry and measured dimensions
- [ ] Detailed module interfaces, clearances, tolerances, and assembly design
- [ ] Traceable STEP/STL/3MF engineering exports

## M3 — Passive prototype
- [ ] Unpowered fit prototype
- [ ] Manual removal and release without power
- [ ] Visibility, ventilation, edge, snag, and service review

## M4 — Electronics bench prototype
- [ ] Electrical architecture, schematic, BOM, qualified review
- [ ] Protected power, local isolation, sensor/indicator bench tests
- [ ] Fault-injection and thermal evidence

## M5 — Firmware
- [ ] Explicit state machine, fault handling, watchdog
- [ ] Versioned authenticated bounded local protocol
- [ ] Unit and hardware-in-loop tests

## M6 — Companion
- [ ] Pairing, diagnostics, noncritical configuration
- [ ] Verify no safety-critical override path

## M7 — Integration and safety
- [ ] Unoccupied fixture integration and failure-mode tests
- [ ] Independent mechanical/electrical safety review
- [ ] Explicit approval before any powered human-worn trial

## M8 — Manufacturing candidate
- [ ] BOM, fabrication profiles, inspection, assembly, maintenance
- [ ] Reproducible exports and provenance
- [ ] Release gates and independent review

Out of scope: certified PPE claims, weapons/hazardous payloads, AI-direct actuation, remote override of local safety.
