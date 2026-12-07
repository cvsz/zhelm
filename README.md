# ZHelm

Original full-scale wearable futuristic helmet prop: modular parametric CAD, a prototype motorized faceplate, ESP32 local control, programmable effects, and an optional PC/mobile supervisory companion.

This is an original design direction, not an Iron Man character/film-prop replica. ZHelm is **not certified protective equipment** and must never be represented as impact, ballistic, respiratory, electrical, or industrial protection.

## Product decisions
- Full-scale wearable prop with adjustable removable liner.
- Original shell, faceplate, visor, and modular service panels.
- Motorized faceplate is prototype-only; independent manual release and local motor isolation are mandatory.
- ESP32 local controller; PC/mobile companion is supervisory only.
- Local-first operation; no cloud, telemetry, or remote inference by default.
- Parametric CAD source is authoritative; exports are derived and traceable.

## Safety boundary
Powered motion must be validated on an unoccupied bench fixture first. Powered movement while worn is blocked until independent mechanical/electrical review and explicit operator approval. The wearer must be able to remove the helmet without firmware, network, battery, or companion-app availability. AI, voice, Bluetooth, Wi-Fi, and remote commands must never override local safety interlocks. Do not charge while worn.

## Repository
- `docs/`: requirements, architecture, design, safety, threat model, validation, manufacturing.
- `design/`: original concepts, identity, views, renders, and asset provenance.
- `cad/`: native parametric source and derived exports.
- `electronics/`: schematics, PCB source, BOM, and bench fixtures.
- `firmware/`: ESP32 firmware and tests.
- `companion/`: optional desktop/mobile supervisory clients.
- `manufacturing/`, `validation/`: fabrication, inspection, and evidence.

## Status
Requirements and repository foundation only. No CAD, electronics, firmware, companion implementation, or physical safety validation is claimed complete. See [roadmap](ROADMAP.md), [requirements](docs/PRODUCT-REQUIREMENTS.md), [architecture](docs/ARCHITECTURE.md), and [safety case](docs/SAFETY-CASE.md).

## Development
Read [AGENTS.md](AGENTS.md) and [canonical ZEAZ policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md). Existing template CI validates repository baseline only, not physical safety.
