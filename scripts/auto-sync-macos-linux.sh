#!/usr/bin/env bash
# GATEMAN: commit and push non-ignored changes every 5 minutes.
set -u
INTERVAL_SECONDS="${1:-300}"
if ! [[ "$INTERVAL_SECONDS" =~ ^[0-9]+$ ]] || [ "$INTERVAL_SECONDS" -lt 30 ]; then
  echo "Interval must be an integer >= 30 seconds (default 300)." >&2; exit 2
fi
ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Not inside a Git repository. Complete GitHub setup first." >&2; exit 1; }
cd "$ROOT" || exit 1
BRANCH="$(git branch --show-current)"
[ -n "$BRANCH" ] || { echo "No current branch. Create/select a branch first." >&2; exit 1; }
git remote get-url origin >/dev/null 2>&1 || { echo "No 'origin' remote. Add your GitHub remote first." >&2; exit 1; }
echo "GATEMAN auto-sync active on '$BRANCH' every ${INTERVAL_SECONDS}s. Press Ctrl+C to stop."
echo "Only non-ignored Git files are considered. Never commit secrets."
while true; do
  if git add -A; then
    if [ -n "$(git status --porcelain)" ]; then
      STAMP="$(date '+%Y-%m-%d %H:%M:%S')"
      if git commit -m "Auto-sync: $STAMP" && git push origin "$BRANCH"; then
        echo "[$STAMP] Changes committed and pushed."
      else
        echo "[$(date '+%H:%M:%S')] Commit/push failed. Will retry next cycle; resolve conflicts/authentication if needed." >&2
      fi
    else
      echo "[$(date '+%H:%M:%S')] No changes to sync."
    fi
  else
    echo "[$(date '+%H:%M:%S')] git add failed; will retry next cycle." >&2
  fi
  sleep "$INTERVAL_SECONDS"
done
