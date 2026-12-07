# ZHelm Agent Contract

## READ FIRST
1. Read https://github.com/cvsz/zeaz/blob/main/zeaz.md (canonical ZEAZ policy).
2. Read this file and the relevant docs before editing.
3. For hardware/motion/power work, read docs/SAFETY-CASE.md, docs/MECHANICAL-ENGINEERING.md, and docs/ELECTRICAL-ENGINEERING.md.
4. Preserve inherited ztemplate governance, CI, security workflows, and ZEAZ tools.

## Scope
ZHelm is an original full-scale wearable futuristic helmet prop. It is not certified PPE, impact protection, respiratory protection, or life-support equipment.

## Non-negotiable safety invariants
- Manual removal works without firmware, network, battery, AI, voice, or companion availability.
- Manual emergency release and local motor isolation are independent of firmware and wireless communications.
- Sensor disagreement, invalid position, obstruction, timeout, abnormal power, overtemperature, watchdog reset, or controller fault inhibits powered movement.
- No automatic closure while worn.
- No remote/AI/voice command overrides a local interlock.
- Powered movement is bench-tested on an unoccupied fixture first. Human-worn powered movement is BLOCKED pending independent mechanical/electrical review and explicit operator approval.
- Do not charge while worn; battery and charging architecture require qualified review.
- Visibility, ventilation, hearing, thermal comfort, and manual removal must not be impaired.
- Never add instructions or code to bypass interlocks or defeat emergency release.

## Engineering
- English for code, identifiers, filenames, commit messages, and technical documents; respond in Thai when requested.
- Keep CAD source authoritative and generated exports traceable.
- Prefer simple modular architecture; avoid unjustified frameworks/services.
- Validate external input; use explicit typed contracts and bounded protocols.
- No secrets, credentials, personal data, or populated environment files in Git.
- No default telemetry/cloud inference. Document and approve data egress.
- AI is advisory only; no direct safety-critical actuation.
- Inspect exact branch/head and preserve user changes before editing.

## Workflow
Inspect → Understand → Plan → Validate → Apply → Test → Verify → Document. Work on feature branches. Open draft PRs for review. Never merge, publish, deploy, mutate repository administration, or trigger paid operations without explicit approval. Do not claim independent review without an actual independent reviewer.

## Evidence
Use PASS, FAIL, SKIPPED, BLOCKED, NOT VERIFIED, and NOT APPLICABLE with reasons. Distinguish documentation from tested behavior. Repository CI is not physical safety evidence.

## Ownership
design/: visual identity/assets. cad/: native parametric source. electronics/: schematics/PCB/BOM. firmware/: embedded code/tests. companion/: supervisory clients. manufacturing/: fabrication/assembly. validation/: test procedures/results.
