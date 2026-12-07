# Threat Model

## Assets and boundaries
Wearer removal/safety; firmware integrity; pairing credentials/configuration; CAD/firmware artifacts and BOM provenance; companion and wireless link. Boundaries: physical controls, ESP32, sensors/actuator wiring, companion, radio, build pipeline, dependencies/assets.

## Threats and controls
| Threat | Control |
|---|---|
| Unauthorized pairing | Authenticated pairing and explicit confirmation |
| Replay/stale command | Request identity, freshness, duplicate rejection |
| Malformed/oversized payload | Strict schema and bounded parser |
| Compromised companion | Supervisory-only authority |
| Firmware tampering | Signed artifacts; verify before OTA enabled |
| Supply-chain compromise | Pin/audit dependencies/actions; SBOM and provenance |
| Secret leakage | No secrets in source, logs, crash reports, artifacts |
| Wireless outage | Local controls remain; motion inhibited on stale state |
| Sensor failure/spoof | Plausibility checks and independent physical limits |
| Remote override | No override API; hardware controls authoritative |

No telemetry/cloud by default. Minimize local diagnostic retention. This is a planning baseline, not a completed security audit.
