
# GitHub Repository Standards (AI‑Assisted Development Framework)

AI‑assisted development works best when repos provide **stable patterns**, **predictable conventions**, and **high‑signal context**. These standards explain **WHAT**, **WHY**, and **HOW**, with emphasis on improving Copilot/Claude performance.

---
## 1) Branch Strategy — `main` / `dev` / `feature/*` (+ `hotfix/*`)

### WHAT
- `main`: production‑ready, version‑tagged, protected.
- `dev`: integration branch for stable development; PRs land here first.
- `feature/*`: short‑lived branches for isolated work.
- `hotfix/*`: urgent fixes destined for `main` and back‑merged to `dev`.

### WHY (AI‑assisted rationale)
- **Consistency** on `main` gives LLMs a canonical reference of style & architecture.
- **Isolation** on `feature/*` reduces conflicting context, improving AI suggestions.
- **Predictable names** help AI generate commits, summaries, and tests aligned to scope.

### HOW
- Protect `main` and `dev`: PRs required, reviews required, status checks required, branch‑up‑to‑date required.
- Name features as `feature/<scope>-<short-desc>`.
- Keep features small; merge early/often.

---
## 2) Pull Requests

### WHAT
A PR template that captures intent, scope, risk, and **AI involvement**.

### WHY (AI‑assisted rationale)
- Structured PRs → better AI summaries, code reviews, and test suggestions.
- Explicit AI usage → traceability and targeted evaluation.

### HOW
- Complete **all sections** in the PR template.
- Include tests (unit/integration/AI evals) and docs where applicable.
- Target `dev` (except hotfixes).

---
## 3) Issues

### WHAT
Issue forms for **Bug**, **Feature**, and **AI Enhancement**.

### WHY (AI‑assisted rationale)
- Clear reproduction steps and acceptance criteria → higher‑quality AI scaffolding and fixes.
- Dedicated AI enhancement form → consistent capture of model/prompt/eval details.

### HOW
- Use the appropriate form.
- Fill in acceptance criteria for features to guide AI test generation.

---
## 4) CI / Status Checks

### WHAT
Conditional Python/Node workflows for linting and tests.

### WHY (AI‑assisted rationale)
- Fast feedback loops help AI and humans iterate safely.
- Status checks protect `main`/`dev` from regressions.

### HOW
- See `.github/workflows/ci.yml`.
- Mark checks as **required** in branch protection.

---
## 5) AI Guidelines

### WHAT
A lightweight policy for prompting, tagging AI‑generated code, evaluations, and safety.

### WHY
- Increases transparency and reproducibility of AI‑assisted changes.
- Improves AI code review context and evaluation comparability.

### HOW
- Follow **AI_GUIDELINES.md**.
- Note AI involvement in PRs and Issues.
