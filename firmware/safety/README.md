# Firmware — safety layer

Local interlocks, plausibility checks, fault latching, and motion inhibit.

Safety invariants (non-negotiable, from [AGENTS.md](../../AGENTS.md)):
- Manual removal works without firmware, network, battery, AI, voice, or companion availability.
- Manual emergency release and local motor isolation are independent of firmware and wireless communications.
- Sensor disagreement, invalid position, obstruction, timeout, abnormal power, overtemperature, watchdog reset, or controller fault inhibits powered movement.
- No automatic closure while worn.
- No remote/AI/voice command overrides a local interlock.

## Status

Not implemented. No firmware source exists in this repository. ROADMAP M5 is not complete.
Powered movement remains BLOCKED pending independent mechanical/electrical review and explicit operator approval.
