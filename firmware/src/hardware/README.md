# Firmware: Hardware Abstraction Layer

**Status: NOT STARTED — pending safety review.**

No hardware abstraction firmware source exists in this directory. Per `docs/FIRMWARE-ARCHITECTURE.md`, this layer provides a narrow HAL for sensors, indicators, and actuator inhibit. Implementation requires:

1. Reviewed hardware selection (ESP32 module, board revision, toolchain).
2. Approved sensor and actuator interfaces.
3. Independent mechanical/electrical safety review.
4. Explicit operator approval before any powered human-worn trial.

This directory remains empty until a reviewed firmware implementation is added. Do not treat the empty directory or this README as a functional implementation.
