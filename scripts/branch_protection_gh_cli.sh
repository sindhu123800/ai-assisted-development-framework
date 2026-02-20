
#!/usr/bin/env bash
set -euo pipefail
OWNER=${1:?"owner required"}
REPO=${2:?"repo required"}

for BR in main dev; do
  echo "Protecting $BR on $OWNER/$REPO"
  gh api     --method PUT     -H "Accept: application/vnd.github+json"     "/repos/$OWNER/$REPO/branches/$BR/protection"     -f required_pull_request_reviews[required_approving_review_count]=1     -f required_status_checks[strict]=true     -f enforce_admins=true     -f allow_force_pushes=false     -f allow_deletions=false     -f required_linear_history=true     -F required_status_checks[contexts][]="CI / python"     -F required_status_checks[contexts][]="CI / node"

done
