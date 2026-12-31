# GATEMAN 5-minute GitHub Auto-Sync

This optional helper stages Git-allowed changes, creates a timestamped commit when changes exist, and pushes to `origin` on the current branch every 300 seconds.

- Windows: `scripts/start-auto-sync-windows.bat`
- macOS/Linux: `bash ./scripts/auto-sync-macos-linux.sh`
- Stop: Ctrl+C
- Requires an initialized Git repository, configured `origin`, a current branch, Git installed, network access, and working GitHub authentication.
- No force-push. Push failures are reported and retried on the next cycle.
- Does not deploy the application. It only syncs Git commits.
- Review `.gitignore` and `git status` before enabling. Never commit credentials or `.env` files.
