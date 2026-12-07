# Product Requirements

## Product
Original full-scale wearable futuristic helmet prop with modular construction, serviceable electronics, programmable non-obstructive effects, and optional motorized faceplate prototype.

## Functional requirements
| ID | Requirement | Priority |
|---|---|---|
| PR-001 | Full-scale fit envelope and adjustable removable liner | Must |
| PR-002 | Original modular shell and documented interfaces | Must |
| PR-003 | Clear optical path and peripheral visibility | Must |
| PR-004 | Manual removal without power/software | Must |
| PR-005 | Independent local motor isolation | Must before powered motion |
| PR-006 | Faceplate state/fault reporting | Should |
| PR-007 | ESP32 local diagnostics/control | Should |
| PR-008 | Lighting that cannot impair vision | Should |
| PR-009 | PC/mobile diagnostics companion | Could |
| PR-010 | Optional audio/voice/HUD without impairing safe use | Could |
| PR-011 | Parametric CAD source and traceable exports | Must |
| PR-012 | Assembly, inspection, maintenance documentation | Must |

## Non-functional
Safety-first; local-first; no default cloud or telemetry; authenticated pairing; bounded protocol; serviceable modules; reproducible CAD/firmware; privacy-preserving diagnostics; explicit failure states.

## Non-goals
Certified PPE, impact/ballistic or respiratory protection, life support, weapons, hazardous payloads, AI actuation, and remote override.

## Acceptance
Every requirement links to a design artifact and verification record. Renders and unit tests cannot satisfy physical safety requirements. Powered human-worn trials require independent review and explicit approval.
