# Contributing to ZHelm

Thank you for contributing. ZHelm follows the canonical ZEAZ engineering policy and the repository contract in [AGENTS.md](AGENTS.md).

## Required reading

Before making changes, read:

1. [Canonical ZEAZ policy](https://github.com/cvsz/zeaz/blob/main/zeaz.md)
2. [AGENTS.md](AGENTS.md)
3. [ZEAZ-INTRODUCTION.md](ZEAZ-INTRODUCTION.md)
4. [README.md](README.md), [SECURITY.md](SECURITY.md), [GOVERNANCE.md](GOVERNANCE.md), and the closest applicable design/engineering documents
5. Applicable nested instructions and task-specific playbooks

## Change lifecycle

Follow **Inspect → Understand → Plan → Validate → Apply → Test → Verify → Document**.

1. Inspect the exact base/head, working tree, instructions, existing behavior, and relevant tests.
2. Identify root cause, scope, assumptions, risks, approvals, and rollback.
3. Create a focused feature branch from the current `main`.
4. Preserve unrelated user changes; do not create unnecessary worktrees or rewrite history.
5. Make the smallest safe change and add/update tests for behavior changes.
6. Run applicable formatting, lint, validation, tests, security checks, and documentation/link checks.
7. Verify the exact commit/PR head; do not reuse results from an older SHA.
8. Update relevant docs and [CHANGELOG.md](CHANGELOG.md).

## Branches and commits

Use concise prefixes: `feat/`, `fix/`, `docs/`, `chore/`, `refactor/`, `test/`, or `security/`. Prefer Conventional Commits. Do not claim a commit is cryptographically signed unless the signature is verified.

## Pull requests and approvals

PRs must describe context, scope, implementation, tests, security/safety impact, compatibility, evidence, known limitations, and rollback. Keep incomplete work in draft. Required checks must pass for the exact PR head.

Independent review must be performed by a genuinely independent eligible reviewer. An author self-review, an automation check, or an unavailable/read-only account is not independent approval. Do not merge, publish, deploy, change repository administration, or bypass required controls without explicit authorization and applicable approvals.

## ZHelm-specific safety constraints

ZHelm is a concept wearable prop, not certified PPE. The current faceplate CAD is static. Manual removal and local motor isolation must remain independent of software and power. Powered mechanism work is unoccupied-fixture only until independent mechanical/electrical review and explicit approval permit otherwise. No automatic closure while worn; no AI, voice, network, or companion override of local interlocks.

## Validation

Run the repository's documented checks for the affected scope. For CAD changes, use the renderer and validator/test commands documented in [cad/README.md](cad/README.md) and the CI workflow. A successful CAD export verifies parsing/export only, not fit, manufacturing suitability, or physical safety.

Repository-administration changes require an authorized admin identity and authenticated read-back verification. Configuration intent alone is not evidence.
