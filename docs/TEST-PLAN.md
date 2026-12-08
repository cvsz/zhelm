# Verification and Test Plan

Every evidence record identifies repository, branch, exact commit, hardware/CAD revision, environment, procedure, result, reviewer, and limitations. Use PASS, FAIL, SKIPPED, BLOCKED, NOT VERIFIED, NOT APPLICABLE for test records; use canonical ZEAZ evidence states for project claims.

## Repository and CAD automation

- Validate Markdown/links, workflow permissions, secret checks, dependency/license review, SAST, and SBOM as applicable.
- Run CAD structural validation and the CAD regression suite.
- Validate renderer shell syntax and headless setup.
- Render assembled/exploded STL and PNG exports plus six orthographic SVGs.
- Parse SVG XML and verify manifest source hash, output sizes, and checksums.
- Confirm assembled/exploded previews differ where presentation offsets are expected.

The 2026-12-08 PR #6 head passed the CAD validator and nine regression tests; the merge commit `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c` has successful `repository-baseline` and `Analyze GitHub Actions` check runs. See [Final-Report.md](../Final-Report.md) for exact run and artifact identifiers. These results verify software/export behavior only.

## Mechanical

Dimensional/interface inspection; fit on appropriate headforms; visibility/ventilation/balance/removal review; manual release with power removed; cable snag and retention inspection; powered mechanism tests on unoccupied fixture only.

## Electrical

Visual/continuity/insulation/connector inspection; protected power and thermal monitoring; sensor/controller fault behavior; independent motor isolation; charging review.

## Firmware

All valid/invalid transitions; stale/missing/disagreeing sensors; obstruction/timeout/undervoltage/overtemperature; watchdog/brownout/disconnect; authentication failure/replay/malformed/oversized messages; fault latch/recovery.

## Companion

Pairing authorization; protocol mismatch; disconnect/stale state/retry/replay; prove no safety override path.

## Powered human-worn use

**BLOCKED** until independent mechanical/electrical review of the exact assembled revision and explicit operator approval. Bench tests, CAD renders, CI, and software unit tests are not wearer-safety evidence.
