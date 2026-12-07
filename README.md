# ZHelm

Original full-scale wearable futuristic helmet prop: modular parametric CAD, a prototype motorized faceplate concept, ESP32 local-control architecture, programmable effects, and an optional PC/mobile supervisory companion.

This is an original design direction, not an Iron Man character/film-prop replica. ZHelm is **not certified protective equipment** and must never be represented as impact, ballistic, respiratory, electrical, or industrial protection.

## Product decisions
- Full-scale wearable prop with adjustable removable liner.
- Original shell, faceplate, visor, and modular service panels.
- Motorized faceplate remains a prototype concept; the current CAD faceplate is static.
- Independent manual release and local motor isolation are mandatory before any powered mechanism work.
- ESP32 local-controller direction; PC/mobile companion is supervisory only.
- Local-first operation; no cloud, telemetry, or remote inference by default.
- Parametric CAD source is authoritative; exports are derived and traceable.

## Safety boundary
The current model contains no actuator, hinge, linkage, motor mount, or powered movement logic. Powered motion must be validated on an unoccupied bench fixture first. Powered movement while worn is blocked until independent mechanical/electrical review and explicit operator approval. The wearer must be able to remove the helmet without firmware, network, battery, or companion-app availability. AI, voice, Bluetooth, Wi-Fi, and remote commands must never override local safety interlocks. Do not charge while worn.

## Repository
- `docs/`: requirements, architecture, design, safety, threat model, validation, manufacturing.
- `design/`: original concepts, identity, views, renders, and asset provenance.
- `cad/`: native parametric source and derived exports.
- `electronics/`: schematics, PCB source, BOM, and bench fixtures.
- `firmware/`: ESP32 firmware and tests.
- `companion/`: optional desktop/mobile supervisory clients.
- `manufacturing/`, `validation/`: fabrication, inspection, and evidence.

## Status
An initial parametric CAD concept and reproducible preview workflow are implemented. OpenSCAD CI rendering verifies parsing/export only; fit, dimensions, geometry suitability, and physical safety remain unverified. Electronics, firmware, companion implementation, and physical validation are not complete. See [roadmap](ROADMAP.md), [requirements](docs/PRODUCT-REQUIREMENTS.md), [architecture](docs/ARCHITECTURE.md), and [safety case](docs/SAFETY-CASE.md).

## Development
Read [AGENTS.md](AGENTS.md) and [canonical ZEAZ policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md). CI validation is not physical safety evidence.
