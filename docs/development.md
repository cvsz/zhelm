# ZHelm Development

Read root AGENTS.md, canonical ZEAZ policy, and relevant engineering docs before changes.

Repository baseline:
```bash
python3 scripts/validate_repo.py
python3 -m unittest discover -s tests -v
```

These validate inherited repository tooling only, not CAD, electronics, firmware, companion behavior, or physical safety. Add stack-specific toolchains when implementation begins. Keep source/export provenance, test fault paths, preserve secrets, and update safety/traceability docs when risks change.

Powered mechanism tests use unoccupied fixtures. Powered human-worn movement is blocked pending independent safety review and explicit approval.
