# Firmware Architecture

ESP32 is the selected controller direction; exact module, framework, toolchain, and board revision require ADR. Prefer ESP-IDF unless a documented trade-off justifies otherwise.

## Layers
- domain/: states, events, invariants, fault taxonomy.
- application/: orchestration and transitions.
- hardware/: narrow HAL for sensors, indicators, actuator inhibit.
- communication/: versioned protocol, pairing, authorization, replay defense.
- safety/: local interlocks, plausibility, fault latching, motion inhibit.
- test/: host unit tests, fakes, hardware-in-loop fixtures.

## State model
UNINITIALIZED, IDLE, CLOSED, OPENING, OPEN, CLOSING, FAULT, MANUAL_RELEASE. Unknown states and invalid transitions fail closed.

## Runtime requirements
Watchdog; bounded tasks/queues/messages; nonblocking critical paths; explicit errors; range/freshness validation; sensor plausibility; fault latching; no remote safety-limit configuration; no AI/companion actuator authority.

Test every transition and fault path. Hardware-in-loop evidence is required before claiming hardware behavior. No powered human-worn operation before independent safety approval.
