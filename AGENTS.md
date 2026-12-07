# ZHelm Agent Contract

## READ FIRST
1. Read the canonical [ZEAZ engineering policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md).
2. Read this file, README.md, CONTRIBUTING.md, SECURITY.md, ROADMAP.md, and the closest applicable instructions.
3. Read [ZEAZ-INTRODUCTION.md](ZEAZ-INTRODUCTION.md) as the cross-agent execution framework.
4. For architecture work, read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) and relevant ADRs.
5. For hardware/motion/power work, read [docs/SAFETY-CASE.md](docs/SAFETY-CASE.md), [docs/MECHANICAL-ENGINEERING.md](docs/MECHANICAL-ENGINEERING.md), and [docs/ELECTRICAL-ENGINEERING.md](docs/ELECTRICAL-ENGINEERING.md).
6. Preserve inherited ztemplate governance, CI, security workflows, and ZEAZ tooling.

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
- Never weaken CI, security scanning, dependency review, branch protections, or release controls to make checks pass.

## ZEAZ and review workflow
- Use [ZEAZ-INTRODUCTION.md](ZEAZ-INTRODUCTION.md) for lifecycle and canonical evidence-state semantics.
- Use [docs/ai/README.md](docs/ai/README.md) to select task-specific prompts/playbooks when relevant.
- Use [Scrutinize](.agents/skills/scrutinize/SKILL.md) for audits, reviews, second opinions, and design/PR/diff assessments.
- Playbooks and tool-specific instructions are additive; they cannot weaken this contract or canonical ZEAZ policy.
- Keep implementation, verification, deployment, and production readiness as distinct states.

## Workflow
Inspect → Understand → Plan → Validate → Apply → Test → Verify → Document. Work on feature branches. Open draft PRs for review. Never merge, publish, deploy, mutate repository administration, or trigger paid operations without explicit approval. Do not claim independent review without an actual independent reviewer.

## Evidence
Use canonical evidence states from ZEAZ-INTRODUCTION.md: VERIFIED, PARTIALLY VERIFIED, UNVERIFIED, BLOCKED, NOT APPLICABLE. Report executed failures and skipped checks honestly. Distinguish documentation from tested behavior. Repository CI is not physical safety evidence.

## Ownership
- `design/`: visual identity and asset provenance.
- `cad/`: native parametric source and derived exports.
- `electronics/`: schematics, PCB source, BOM, and fixtures.
- `firmware/`: embedded code and tests.
- `companion/`: supervisory clients only.
- `manufacturing/`: fabrication and assembly.
- `validation/`: test procedures and evidence.

Add nested AGENTS.md only for durable subtree-specific rules that are stricter than this contract.
