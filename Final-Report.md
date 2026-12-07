# ZHelm Foundation Report

## Decisions applied
- Full-scale wearable prop.
- Original futuristic design direction, not a copyrighted character/film-prop replica.
- Motorized faceplate as prototype concept.
- Independent manual release and local motor isolation.
- ESP32 local controller plus optional PC/mobile supervisory companion.
- Local-first operation; no default cloud/telemetry.
- AI/voice/remote interfaces cannot override local safety.

## Repository changes
Specialized project identity and agent contract while preserving inherited ZEAZ governance, CI, security workflows, and tools. Added product requirements, architecture, design, mechanical/electrical, firmware/companion, safety, threat-model, test, manufacturing, assembly, maintenance, and ADR documentation.

## Evidence status
Repository inspection: PASS. Documentation authored in feature branch: PASS. Local validation: NOT RUN. CI on PR head: NOT RUN. CAD/electronics/firmware/companion: NOT STARTED. Physical validation and independent safety review: NOT STARTED. Powered human-worn trial: BLOCKED.

## Residual risks
Faceplate mechanism, actuator/sensors, battery, visor material, thermal behavior, ergonomics, and tolerances remain unspecified and unvalidated. Keep powered motion disabled until the complete system passes review and tests.

## Next
Complete traceability/risk register and original orthographic concepts, then select CAD/mechanical architecture through ADR.
