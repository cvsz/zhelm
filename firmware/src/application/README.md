# Firmware: Application Layer

**Status: NOT STARTED — pending safety review.**

No application-layer firmware source exists in this directory. Per `docs/FIRMWARE-ARCHITECTURE.md`, the application layer handles orchestration and state transitions. Implementation requires:

1. Reviewed state-machine design (UNINITIALIZED, IDLE, CLOSED, OPENING, OPEN, CLOSING, FAULT, MANUAL_RELEASE).
2. Approved fault handling and watchdog configuration.
3. Independent mechanical/electrical safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until a reviewed firmware implementation is added. Do not treat the empty directory or this README as a functional implementation.
