# ZHelm Roadmap

Checked items indicate decisions, documentation, or source/automation scaffolding only; they do not imply a physical prototype or safety validation.

## M0 — Foundation
- [x] Full-scale wearable-prop scope
- [x] Original design direction
- [x] Static motorized-faceplate concept direction (visual model only)
- [x] ESP32 + PC/mobile hybrid supervisory topology
- [x] Safety boundary and invariants documented
- [x] Requirement traceability and initial risk register

## M1 — Industrial design
- [x] Original identity and initial design language
- [x] Parametric concept envelope and assembled/exploded preview modes
- [x] Six orthographic SVG preview modes and reproducible renderer source
- [ ] Review front/rear/left/right/top/bottom views against product requirements
- [ ] Fit, visibility, service-access, and ventilation envelope
- [ ] Asset originality/provenance review

## M2 — Parametric CAD
- [x] Select initial concept CAD tool via ADR (OpenSCAD)
- [x] Initial modular envelope source
- [x] Reproducible CAD export pipeline and SHA-256 manifest
- [ ] Headform-based fit geometry and measured dimensions
- [ ] Detailed module interfaces, clearances, tolerances, and assembly design
- [ ] Traceable engineering exports and dimensioned drawings

## M3 — Passive prototype
- [ ] Unpowered fit prototype
- [ ] Manual removal and release evaluation without power
- [ ] Visibility, ventilation, edge, snag, and service review

## M4 — Electronics bench prototype
- [ ] Electrical architecture, schematic, BOM, and qualified review
- [ ] Protected power, local isolation, sensor/indicator bench tests
- [ ] Fault-injection and thermal evidence

## M5 — Firmware
- [ ] Explicit state machine and fault handling
- [ ] Versioned authenticated bounded local protocol
- [ ] Unit and hardware-in-loop tests

## M6 — Companion
- [ ] Pairing, diagnostics, and noncritical configuration
- [ ] Verify no safety-critical override path

## M7 — Integration and safety
- [ ] Unoccupied-fixture integration and failure-mode tests
- [ ] Independent mechanical/electrical safety review
- [ ] Explicit approval before any powered human-worn trial

## M8 — Manufacturing candidate
- [ ] BOM, fabrication profiles, inspection, assembly, and maintenance package
- [ ] Reproducible engineering exports and provenance
- [ ] Release gates and independent review

Out of scope: certified PPE claims, weapons or hazardous payloads, AI-direct actuation, and remote override of local safety controls.
