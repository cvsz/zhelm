# Mechanical Engineering

This is a design-review specification, not a fabrication recipe or proof of structural safety.

## Modules
Main shell/crown; brow and cheek panels; faceplate/visor; inner frame/liner; rear access; electronics enclosure; strain-relieved cable guides; removable lighting.

Each module needs revisioned interfaces, material, mass estimate, fastener/service strategy, and inspection criteria.

## Faceplate requirements
Concept states: CLOSED, OPENING, OPEN, CLOSING, FAULT, MANUAL_RELEASE. Exact motion geometry and actuator selection require engineering analysis and ADR.

Required: independent manual release; independent local motor isolation; no automatic closure while worn; position plausibility/travel monitoring; obstruction inhibit; bounded activation and timeout; no remote override; manual release remains operable with power/software unavailable.

Never increase force/speed to overcome obstruction. Develop and test powered movement on an unoccupied fixture only.

## Fit and service
Removable padding; no sharp edges/exposed pinch points; adequate peripheral vision/ventilation; quick access to release and isolation; battery/electronics isolated from skin; cable routing must not snag or obstruct removal.

## Verification
Record dimensional inspection, unoccupied repeated-cycle tests, fault injection, manual-release checks, and reviewer/date/revision. Independent review is required before any powered human-worn trial.
