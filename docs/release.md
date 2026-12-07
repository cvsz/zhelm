# ZHelm Release Policy

Release artifacts only with exact source revision and applicable validation evidence. CAD exports include source revision, units, tool version, settings, and checksums. Firmware artifacts require reproducible builds and signing before update capability is enabled. Keep BOM, license/asset provenance, changelog, and residual risks current.

Required gates: exact-head CI/security; source/diff review; CAD/firmware provenance; independent reviews and approvals; accurate safety-case state. Never claim certified PPE, safe powered human-worn operation, completed security audit, or production readiness without authoritative evidence. Publishing does not authorize physical use.
