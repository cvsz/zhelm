# Companion Architecture

Optional desktop/mobile companion for pairing, diagnostics, noncritical configuration, firmware version display, and event history.

## Authority
Supervisory only. ESP32 and physical controls own local behavior. Companion cannot force movement, clear a safety inhibit, disable motor isolation, or override manual release.

## Connectivity
Local connectivity by default. BLE/Wi-Fi transport requires ADR. Pairing/authentication, per-session authorization, freshness, replay defense, bounded payloads, and protocol version negotiation are required.

No cloud backend, telemetry, or remote inference by default. Any data egress requires documented classification, destination, retention, authentication, cost, and explicit approval.

AI/voice may explain status or propose noncritical settings only; never actuate safety-critical hardware or suppress a fault.
