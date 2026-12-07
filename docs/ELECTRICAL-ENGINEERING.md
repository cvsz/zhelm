# Electrical Engineering

No circuit, component rating, battery pack, or wiring topology is approved by this document.

## Functional blocks
ESP32 controller/regulated logic power; position and temperature sensing; power-status monitoring; protected actuator interface; independent local isolation; LED/audio outputs; protected battery/charging; serviceable labeled connectors.

## Battery and power
Select cells, pack, protection, wiring, connectors, enclosure, charging, and thermal limits only after qualified review using manufacturer specifications and applicable standards. No unprotected battery against the head. Do not charge while worn. Stop use and obtain qualified assessment if damage or abnormal heat is observed.

## Safety
Manual release and motor isolation are independent of MCU and companion. Firmware cannot defeat physical isolation. Sensor faults, watchdog reset, undervoltage, overtemperature, and brownout inhibit actuator operation. Software telemetry is not the sole thermal protection.

## Verification
Maintain schematic/PCB revisions, BOM, electrical inspection, bench tests, fault injection, and thermal/power evidence. No powered human-worn tests before independent review.
