# Firmware — domain layer

States, events, invariants, and fault taxonomy for the ESP32 controller.

Per [docs/FIRMWARE-ARCHITECTURE.md](../../docs/FIRMWARE-ARCHITECTURE.md), the state model is:

UNINITIALIZED → IDLE → CLOSED / OPENING → OPEN / CLOSING → FAULT / MANUAL_RELEASE

Unknown states and invalid transitions fail closed.

## Status

Not implemented. No firmware source exists in this repository. ROADMAP M5 is not complete.
Powered movement remains BLOCKED pending independent mechanical/electrical review and explicit operator approval.
