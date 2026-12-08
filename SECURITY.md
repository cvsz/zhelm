# ZHelm Security Policy

Security reports and engineering changes are governed by the canonical ZEAZ policy and this repository's safety boundary.

## Reporting a vulnerability

Do not disclose exploitable vulnerabilities in public issues, pull requests, discussions, commit messages, logs, or generated evidence bundles. Use GitHub private vulnerability reporting/security advisories when enabled, or the repository's documented private security contact.

Include affected versions/commits, reproduction details, impact, prerequisites, and suggested remediation when available. Do not include credentials, personal data, or live exploit payloads beyond what is necessary for private triage.

## Supported versions

ZHelm has not published a production release or a supported-version schedule. Until a release policy is approved, report security issues against the current default branch and identify the affected commit/revision.

## Security boundaries

- Keep credentials, private keys, tokens, personal data, and populated environment files out of source, issues, logs, screenshots, and CI artifacts.
- Validate untrusted input and enforce authentication/authorization at trust boundaries in any future firmware, companion, or service implementation.
- Use bounded protocols, strict parsing, freshness/replay protection, least privilege, and secret-free diagnostics.
- Treat companion, wireless, AI, voice, and remote interfaces as untrusted supervisory surfaces. They must never override physical release or local motor isolation.
- No cloud, telemetry, or remote inference by default; document and explicitly approve data egress before adding it.
- Pin/review dependencies and Actions; retain dependency review, CodeQL, secret checks, and repository baseline checks where applicable.
- Do not weaken CI, security gates, or branch controls to obtain a passing build.

## Repository controls and evidence

The repository includes CI and security workflows, but their presence does not prove effective branch protection, required-review settings, Actions permissions, secret-scanning configuration, or Dependabot settings. Verify effective settings through authorized GitHub read-back. Missing administration permission is a blocker, not evidence of compliance.

## Incident handling

For a suspected incident: preserve relevant evidence without copying secrets into public records; contain within authorized scope; rotate/revoke exposed credentials through the authorized owner; assess affected commits, artifacts, dependencies, and downstream systems; remediate; verify; and document disclosure and rollback decisions.

## Product safety

ZHelm is not certified PPE. A cybersecurity control or passing software test does not establish mechanical/electrical safety. AI and remote clients are advisory only and cannot bypass local safety interlocks.
