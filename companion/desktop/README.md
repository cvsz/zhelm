# Companion: Desktop Client

**Status: NOT STARTED — pending safety review.**

No desktop companion application exists in this directory. Per `docs/COMPANION-ARCHITECTURE.md`, the companion is supervisory only — for pairing, diagnostics, noncritical configuration, firmware version display, and event history. It cannot force movement, clear safety inhibits, disable motor isolation, or override manual release. Implementation requires:

1. Reviewed companion transport design (BLE/Wi-Fi requires ADR).
2. Approved pairing/authentication and per-session authorization.
3. Verified no safety-critical override path.
4. Independent safety review.
5. Explicit operator approval before any powered human-worn trial.

This directory remains empty until an approved companion implementation is added. Do not treat the empty directory or this README as an implemented companion.
