# Firmware: Communication Layer

**Status: NOT STARTED — pending safety review.**

No communication-layer firmware source exists in this directory. Per `docs/FIRMWARE-ARCHITECTURE.md`, this layer handles versioned protocol, pairing, authorization, and replay defense. Implementation requires:

1. Reviewed protocol design (bounded payloads, authentication, freshness, replay defense).
2. Approved authentication and pairing mechanism.
3. Independent safety review of all communication-to-actuation paths.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until a reviewed firmware implementation is added. Do not treat the empty directory or this README as a functional implementation.
