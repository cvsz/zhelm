# ZHelm System Architecture

## Context
ZHelm is an original full-scale wearable helmet prop with modular CAD, prototype motorized faceplate concept, ESP32 local controller, lighting, and optional PC/mobile companion. It is not protective equipment.

## Topology
```text
PC / Mobile companion (diagnostics, noncritical configuration)
                    |
          authenticated local link
                    |
             ESP32 controller
       +------------+-------------+
       |            |             |
   state model   sensors     noncritical I/O
       |            |         LEDs / audio
       +------------+-------------+
                    |
          locally gated actuator path

Independent wearer-local path:
  manual release + motor power isolation
  (not dependent on MCU, app, network, or battery)
```

This is conceptual, not an electrical schematic or fabrication instruction.

## Trust boundaries
- Physical wearer controls have highest priority.
- ESP32 coordinates local state but is not a safety-certified controller.
- Companion is untrusted supervisory software; it cannot force movement or clear interlocks.
- AI/voice is advisory only.
- Firmware artifacts must be traceable; signed update process is required before OTA is enabled.

## Firmware layers
Domain states/invariants; application orchestration; hardware abstraction; bounded authenticated communication; safety supervision. Firmware supervision supplements, never replaces, physical isolation/release.

## Protocol
Versioned schema, bounded payloads, authentication, authorization, freshness, replay defense, strict enum/range validation, and secret-free logs. No command may force motion, ignore faults, or bypass local controls.

## CAD source of truth
Native parametric source is authoritative. STEP/STL/3MF are derived. Record tool/version, source revision, units, export settings, and checksums.

## Failure behavior
Communication loss, controller reset, watchdog, sensor disagreement, obstruction, invalid position, thermal warning, or abnormal power inhibits powered movement. Manual release remains independent.

## Decisions requiring ADR
CAD tool, mechanical linkage, actuator/sensors, battery/charging architecture, firmware framework, companion transport, and visor material.

Architecture documentation is not a validated design or evidence of safe wearable use.
