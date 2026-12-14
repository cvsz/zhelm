# Companion Applications

Optional desktop/mobile supervisory clients for pairing, diagnostics, noncritical configuration, and event history. The companion must never own safety-critical actuation or override local interlocks.

Structure:
- `desktop/` — optional desktop supervisory client.
- `mobile/` — optional mobile supervisory client.
- `shared/` — shared protocol types, pairing helpers, event-history models.
- `tests/` — unit and integration tests.

## Status

No companion application is currently implemented.
ROADMAP M6 (pairing, diagnostics, noncritical configuration; verify no safety-critical override path) is not complete.
