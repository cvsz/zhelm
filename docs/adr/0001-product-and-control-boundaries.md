# ADR 0001: Product and Control Boundaries

- Status: Accepted
- Date: 2026-12-08
- Owners: @cvsz

## Context
Prior discussion selected full-scale wearable, original futuristic design, motorized faceplate concept, and hybrid ESP32 plus PC/mobile companion.

## Decision
Original wearable prop, not a protected character/film-prop replica. Faceplate motion is prototype-only. Manual release and local motor isolation are independent of software/power. ESP32 handles local coordination; companion is supervisory. AI/voice/network cannot override local safety. Local-first operation, no default cloud/telemetry. CAD source is authoritative.

## Alternatives
Static faceplate remains a fallback if powered concept cannot satisfy safety. Cloud-controlled actuation and AI-direct motor control are rejected.

## Consequences
Separate mechanical, electrical, firmware, companion, and physical validation are required. Powered feature remains disabled or is removed if manual release/isolation/fault behavior cannot be demonstrated.

## Validation
Unoccupied bench tests, independent release/isolation verification, independent safety review, and explicit approval before any powered human-worn trial.
