# Firmware: Safety Supervision Layer

**Status: NOT STARTED — pending safety review.**

No safety supervision firmware source exists in this directory. Per `docs/FIRMWARE-ARCHITECTURE.md`, this layer handles local interlocks, plausibility checks, fault latching, and motion inhibit. Implementation requires:

1. Reviewed safety interlock design (sensor disagreement, obstruction, invalid position, timeout, abnormal power, overtemperature, watchdog, controller fault).
2. Approved fault-latching and fail-closed behavior.
3. Independent mechanical/electrical safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until a reviewed firmware implementation is added. Do not treat the empty directory or this README as a functional implementation.
