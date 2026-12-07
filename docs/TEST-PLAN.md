# Verification and Test Plan

Every evidence record identifies repository, branch, exact commit, hardware/CAD revision, environment, procedure, result, reviewer, and limitations. Use PASS, FAIL, SKIPPED, BLOCKED, NOT VERIFIED, NOT APPLICABLE.

## Repository
Validate Markdown/links, workflow permissions, secret scanning, tests, dependency/license review, SAST, and SBOM.

## Mechanical
Dimensional/interface inspection; fit on appropriate headforms; visibility/ventilation/balance/removal review; manual release with power removed; cable snag and retention inspection; powered mechanism tests on unoccupied fixture only.

## Electrical
Visual/continuity/insulation/connector inspection; protected power and thermal monitoring; sensor/controller fault behavior; independent motor isolation; charging review.

## Firmware
All valid/invalid transitions; stale/missing/disagreeing sensors; obstruction/timeout/undervoltage/overtemperature; watchdog/brownout/disconnect; auth failure/replay/malformed/oversized messages; fault latch/recovery.

## Companion
Pairing authorization; protocol mismatch; disconnect/stale state/retry/replay; prove no safety override path.

## Powered human-worn use
BLOCKED until independent mechanical/electrical review of exact assembled revision and explicit operator approval. Bench tests are not wearer-safety evidence.
