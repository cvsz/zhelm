# OPENCODE.md — ZHelm OpenCode Instructions

Read `AGENTS.md` first and use `ZEAZ-INTRODUCTION.md` as the shared execution framework.

## Working contract
- Inspect exact repository state and preserve unrelated work.
- Follow the ZHelm safety invariants in AGENTS.md and docs/SAFETY-CASE.md.
- ZHelm is a wearable prop, not certified PPE.
- Manual release and local motor isolation are independent of firmware/power/network.
- Powered mechanism tests are unoccupied-fixture only; human-worn powered movement is blocked pending independent review and explicit approval.
- AI, voice, network, and companion clients are supervisory only and cannot override local safety.
- Keep CAD source authoritative; preserve asset provenance and export traceability.
- Prefer minimal modular architecture; validate input; never expose secrets.
- Preserve inherited CI/security controls and use relevant ZEAZ playbooks.
- Use canonical evidence states and distinguish implementation, verification, deployment, and readiness.
- Never merge, publish, deploy, or mutate production/repository controls without explicit approval.
