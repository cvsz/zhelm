# Firmware

ESP32 local-controller direction. Domain states/invariants; application orchestration; hardware abstraction; bounded authenticated communication; safety supervision.

Layer structure:
- `domain/` — states, events, invariants, fault taxonomy.
- `application/` — orchestration and transitions.
- `hardware/` — narrow HAL for sensors, indicators, actuator inhibit.
- `communication/` — versioned protocol, pairing, authorization, replay defense.
- `safety/` — local interlocks, plausibility, fault latching, motion inhibit.
- `test/` — host unit tests, fakes, hardware-in-loop fixtures.

## Status

No firmware implementation or hardware validation is currently claimed.
ROADMAP M5 (explicit state machine, fault handling, watchdog; versioned authenticated bounded local protocol; unit and hardware-in-loop tests) is not complete.

Powered movement is bench-tested on an unoccupied fixture first. Human-worn powered movement is BLOCKED pending independent mechanical/electrical review and explicit operator approval.
No remote/AI/voice command overrides a local interlock.
