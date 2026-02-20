
# AI‑Assisted Development Framework (Repo Standards Pack)

This repository scaffold packages **best practices for AI‑assisted development** so tools like **GitHub Copilot** and **Claude** work with **predictable structure, high‑signal context, and guardrails**.

> Drop this into a new repository and you get: a branching model, PR/Issue templates, CI hooks, and documentation tuned for LLM‑assisted workflows.

## What you get
- Branching model: `main` / `dev` / `feature/*` (+ `hotfix/*`)
- PR template designed for AI context
- Issue templates (Bug, Feature, AI Enhancement)
- CI workflow (conditional Python/Node lint & test)
- AI usage & review guidelines
- Branch protection guide (manual + GitHub CLI)

## Quick start
```bash
# 1) Unzip the pack and enter the folder
unzip ai-assisted-dev-framework.zip
cd ai-assisted-dev-framework

# 2) Initialize a new repo and set default branches
git init
git add .
git commit -m "chore: bootstrap AI-assisted repo standards"

# 3) Create remote and branches
# Replace <OWNER>/<REPO>
gh repo create <OWNER>/<REPO> --public --source . --remote origin --push

git checkout -b dev
git push -u origin dev

# 4) (Optional) Protect branches via GitHub CLI
gh auth status
bash scripts/branch_protection_gh_cli.sh <OWNER> <REPO>

# 5) Start developing features
git checkout -b feature/ai-eval-pipeline
# ... code ...
```

## Folder structure
```
/ (repo root)
 ├── docs/
 │   ├── GitHub_Repository_Standards.md
 │   └── branch-protection.md
 ├── scripts/
 │   └── branch_protection_gh_cli.sh
 ├── .github/
 │   ├── ISSUE_TEMPLATE/
 │   │   ├── bug_report.yml
 │   │   ├── feature_request.yml
 │   │   ├── ai_enhancement.yml
 │   │   └── config.yml
 │   ├── workflows/
 │   │   └── ci.yml
 │   ├── CODEOWNERS (optional)
 │   └── pull_request_template.md
 ├── AI_GUIDELINES.md
 ├── CONTRIBUTING.md
 ├── CHANGELOG.md
 ├── .editorconfig
 └── .gitignore
```

## Using the templates
- **PRs**: Fill out intent, AI involvement, tests, and context — this improves AI summaries, code review prompts, and test generation.
- **Issues**: Use **Bug**, **Feature**, or **AI Enhancement** forms — this gives LLMs better input to scaffold fixes/features/evals.

## CI overview
- Runs on PRs to `dev` and `main`.
- Python job runs only if `requirements.txt` or `pyproject.toml` is present.
- Node job runs only if `package.json` is present.

See [docs/GitHub_Repository_Standards.md](docs/GitHub_Repository_Standards.md) for **WHAT / WHY / HOW** rationale tuned for AI workflows.
