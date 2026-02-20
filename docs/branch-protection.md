
# Branch Protection (Guide)

Protect `main` and `dev` to enforce reviews and status checks.

## GitHub UI
1. Settings → Branches → Branch protection rules → **Add rule**
2. Branch name pattern: `main` (repeat for `dev`)
3. Enable:
   - Require a pull request before merging
   - Require approvals (1–2)
   - Require status checks to pass (select CI checks)
   - Require branches to be up to date before merging
   - Include administrators (recommended)

## GitHub CLI (automated)
> Requires `gh` CLI with `gh auth login` and `repo` scope.

```bash
bash scripts/branch_protection_gh_cli.sh <OWNER> <REPO>
```
