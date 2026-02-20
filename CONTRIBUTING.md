
# Contributing

Thanks for contributing! This project follows an **AI‑assisted development workflow**.

## Branching model
- `main`: production‑ready. Protected.
- `dev`: integration branch. Protected.
- `feature/<scope>-<desc>`: short‑lived work branches.
- `hotfix/<desc>`: urgent fixes to production; merge back to `main` and `dev`.

### Naming examples
```
feature/vector-store-integration
feature/ai-eval-pipeline
hotfix/docs-typo
```

## Commit messages
Use **Conventional Commits** to help AI tools infer change type and generate changelogs:
```
feat(auth): add OIDC login flow
fix(evals): correct accuracy threshold for v2
chore(deps): bump numpy to 1.26
docs(README): clarify branch strategy
refactor(agent): extract router
```

## Pull Requests
- Target `dev` (or `main` for hotfixes only).
- Keep PRs small and focused; this produces better AI reviews.
- Complete the PR template (AI involvement, tests, context).
- Ensure CI passes (lint/tests/security scans as applicable).

## Reviews
- At least **1 approval** for `dev`, **2 approvals** for `main` (recommended).
- Prefer *specific, testable* feedback. Add acceptance criteria where possible.

## AI assistance
See **AI_GUIDELINES.md** for:
- Prompts to scaffold code/tests
- Tagging AI‑generated blocks
- Running AI evaluation tests
- Recording model, prompt, and dataset changes
