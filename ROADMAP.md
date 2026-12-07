# ZHelm Roadmap

Checked items mean decisions/documentation only, not physical prototype completion.

## M0 — Foundation
- [x] Full-scale wearable-prop scope
- [x] Original design direction
- [x] Motorized faceplate prototype concept
- [x] ESP32 + PC/mobile hybrid supervisory topology
- [x] Safety boundary and invariants documented
- [ ] Requirement traceability and risk register

## M1 — Industrial design
- [ ] Original identity and design language
- [ ] Front/rear/left/right/top/bottom orthographic views
- [ ] Isometric and exploded concept views
- [ ] Fit, visibility, service-access envelope
- [ ] Asset originality/provenance review

## M2 — Parametric CAD
- [ ] Select CAD tool via ADR
- [ ] Master assembly and modular interfaces
- [ ] Shell, faceplate, visor, inner frame, liner
- [ ] Clearances, tolerances, assembly sequence
- [ ] Traceable STEP/STL/3MF exports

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
