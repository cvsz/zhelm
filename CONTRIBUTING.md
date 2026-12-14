# Contributing

Thanks for contributing to projects created from this template.

## Development workflow

1. Fork or create a feature branch from `main`.
2. Keep changes focused and reviewable.
3. Add or update tests for behavior changes.
4. Run the repository's formatting, linting, test, build, and security checks.
5. Update documentation and `CHANGELOG.md` when relevant.
6. Open a pull request and complete the checklist.

## Branch naming

Use concise prefixes such as `feat/`, `fix/`, `docs/`, `chore/`, `refactor/`, `test/`, or `security/`.

## Commit guidance

Prefer Conventional Commits, for example:

- `feat: add project scaffolding`
- `fix: handle empty configuration`
- `security: harden token validation`
- `docs: update deployment guide`

## Pull requests

Pull requests should explain the problem, implementation, testing, security impact, compatibility impact, and rollback plan where applicable. Do not bypass quality or security checks to make a pull request green.

## Commit signing (GPG)

All commits to this repository should be GPG-signed. This provides cryptographic
attribution and protects the supply chain against unsigned or tampered commits.

### One-time setup

1. Generate a GPG key if you do not already have one:

   ```bash
   gpg --full-generate-key
   ```

2. List your secret keys and copy the key ID:

   ```bash
   gpg --list-secret-keys --keyid-format=long
   ```

3. Tell Git to use your key and sign commits by default:

   ```bash
   git config --global user.signingkey <YOUR_KEY_ID>
   git config --global commit.gpgsign true
   ```

4. Tell Git about your GPG program (required on some Windows setups):

   ```bash
   git config --global gpg.program gpg
   ```

### Verifying a signed commit

```bash
git log --show-signature -1
```

CI verifies that commits are GPG-signed where a signing key is configured in the
CI environment; unsigned commits from contributors without a configured key are
documented but do not block the build.

## Security

Do not report exploitable vulnerabilities in public issues. Follow `SECURITY.md`.


## Repository validation

Before opening or updating a pull request, run the repository validator when your change affects template structure or documentation:

```bash
make validate-template
```

Do not merge from an older green commit after the PR head changes. Required checks must pass for the current exact head.

Repository-administration changes require an authenticated admin identity and read-back verification with `scripts/github_admin.py --verify`; configuration intent alone is not evidence.
