# ZHelm Governance

## Authority and scope

ZHelm is governed by the canonical [ZEAZ engineering policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md), repository [AGENTS.md](AGENTS.md), and this project-specific contract. Local rules may be stricter; they must not weaken canonical policy or the product safety boundary.

## Roles and separation of duties

- **Maintainer/author:** proposes and implements changes, provides evidence, and owns remediation.
- **Independent reviewer:** assesses changes without relying on the author's self-attestation; must have eligible repository access and submit an actual review.
- **Repository administrator:** manages GitHub settings and access through explicitly authorized, auditable changes.
- **Qualified mechanical/electrical reviewer:** assesses physical design and safety within their competence; CI or software review cannot substitute for this role.

Do not represent an automated check, author self-review, or unavailable/read-only account as independent approval.

## Change control

Use focused feature branches and pull requests. Required checks must pass for the exact current head. Keep incomplete changes in draft. Merge, release, deployment, publication, repository-administration changes, permission changes, and security-control exceptions require explicit authorization and the applicable approvals.

Follow **Inspect → Understand → Plan → Validate → Apply → Test → Verify → Document**. Preserve user changes and prefer the smallest reversible scope.

## Evidence and readiness

Use the canonical evidence states in [ZEAZ-INTRODUCTION.md](ZEAZ-INTRODUCTION.md): VERIFIED, PARTIALLY VERIFIED, UNVERIFIED, BLOCKED, and NOT APPLICABLE. Keep implementation, verification, deployment, and production readiness distinct. Accepted risk does not convert an unverified gate into VERIFIED.

The 2026-12-08 CAD preview PR #6 was merged at `8da30bd158cb2ffdb14c7fb75c1a5d8d49ecbe6c`. GitHub reports two successful check runs on that merge commit. The PR has no submitted review records; independent review is therefore UNVERIFIED. This is a recorded governance gap and must not be described as an approved independent review.

## Product safety governance

ZHelm is a wearable prop concept, not certified PPE. Powered human-worn movement remains BLOCKED pending independent mechanical/electrical review of the exact assembled revision and explicit operator approval. Software, AI, CI, and documentation cannot waive physical safety gates.

## Repository administration

Do not infer effective branch protection, required reviews/checks, Actions permissions, secret scanning, or dependency security settings from workflow files or scripts. Use authenticated provider read-back. Never change access or protection settings without explicit authorization.

## Amendments and exceptions

Governance changes and exceptions require a pull request explaining rationale, scope, impact, duration, compensating controls, validation, owner, and rollback. Do not normalize routine bypass of required checks or independent review.
