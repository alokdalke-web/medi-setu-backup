

branch="${1:-$(git rev-parse --abbrev-ref HEAD)}"
allowed_regex="^(main|master|develop|staging)$|^(feat|fix|refactor|chore|hotfix|release|docs|test|perf)\/[a-z0-9._-]+$"

if ! echo "$branch" | grep -Eq "$allowed_regex"; then
  echo "Branch name '$branch' does not match the required naming convention."
  echo "  Allowed: main, master, develop, staging"
  echo "  Or:      <type>/<description>  (e.g. feat/appointment-reminders)"
  echo "  Types:   feat, fix, refactor, chore, hotfix, release, docs, test, perf"
  exit 1
fi
