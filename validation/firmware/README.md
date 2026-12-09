# Validation: Firmware

**Status: NOT STARTED — pending safety review.**

No firmware validation procedures or evidence exist in this directory. Per `docs/TEST-PLAN.md`, firmware validation includes all valid/invalid transitions, stale/missing/disagreeing sensors, obstruction/timeout/undervoltage/overtemperature, watchdog/brownout/disconnect, auth failure/replay/malformed/oversized messages, fault latch/recovery. Host unit tests alone do not validate hardware behavior; hardware-in-loop evidence is required. Implementation requires:

1. Approved firmware test procedures.
2. Executed unit and hardware-in-loop tests with recorded results.
3. Independent safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until approved validation procedures and evidence are added. Do not treat the empty directory or this README as validation evidence.
