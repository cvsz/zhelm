# ZHelm System Architecture

## Context

ZHelm is an original full-scale wearable helmet prop concept with modular CAD, a possible future faceplate mechanism, an ESP32 local-controller direction, noncritical lighting/audio, and an optional PC/mobile companion. It is not protective equipment. The current CAD faceplate is static; the topology below is conceptual and does not represent implemented electronics or firmware.

## Conceptual topology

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
          locally gated actuator path (future concept)

Independent wearer-local path:
  manual release + motor power isolation
  (not dependent on MCU, app, network, or battery)
```

This is a conceptual boundary diagram, not an electrical schematic, wiring plan, or fabrication instruction.

## Trust boundaries

- Physical wearer controls have highest priority.
- ESP32 is a proposed local controller, not a safety-certified controller.
- Companion is untrusted supervisory software; it cannot force movement or clear interlocks.
- AI/voice is advisory only and must not directly actuate safety-critical functions.
- Firmware artifacts must be traceable; signed update process is required before OTA is enabled.

## Protocol requirements

Any future protocol requires a versioned schema, bounded payloads, authentication, authorization, freshness, replay defense, strict enum/range validation, and secret-free logs. No command may force motion, ignore faults, or bypass local controls.

## CAD source of truth

Native parametric source is authoritative. STEP/STL/3MF are derived. Record tool/version, source revision, units, export settings, and checksums. The current OpenSCAD pipeline produces concept meshes and visualization previews only; it is not a manufacturing release.

## Failure behavior

Communication loss, controller reset, watchdog, sensor disagreement, obstruction, invalid position, thermal warning, or abnormal power must inhibit any future powered movement. Manual release and local isolation remain independent.

## Decisions requiring ADR

Mechanical linkage, actuator/sensors, battery/charging architecture, firmware framework, companion transport, and visor material require engineering analysis and documented decisions before implementation.

Architecture documentation is not a validated design or evidence of safe wearable use.
