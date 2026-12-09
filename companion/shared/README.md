# Companion: Shared Code

**Status: NOT STARTED — pending safety review.**

No shared companion code exists in this directory. Per `docs/COMPANION-ARCHITECTURE.md`, shared code would handle protocol framing, authentication, pairing, and event history for companion clients. It must remain supervisory only — no safety-critical actuation authority. Implementation requires:

1. Reviewed shared protocol and authentication design.
2. Verified no safety-critical override path.
3. Independent safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until an approved shared implementation is added. Do not treat the empty directory or this README as implemented code.
