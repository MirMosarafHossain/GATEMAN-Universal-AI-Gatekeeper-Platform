# GATEMAN: commit and push non-ignored changes every 5 minutes.
# Run from the project root after configuring Git remote and authentication.
param([int]$IntervalSeconds = 300)
$ErrorActionPreference = 'Stop'

function Invoke-Git([string[]]$GitArgs) {
  & git @GitArgs
  if ($LASTEXITCODE -ne 0) { throw "git $($GitArgs -join ' ') failed (exit $LASTEXITCODE). Auto-sync paused." }
}

$root = (& git rev-parse --show-toplevel 2>$null)
if ($LASTEXITCODE -ne 0 -or -not $root) { throw 'This folder is not a Git repository. Complete the GitHub setup first.' }
Set-Location $root
$branch = (& git branch --show-current).Trim()
if (-not $branch) { throw 'No current branch. Create/select a branch before starting auto-sync.' }
$remotes = (& git remote).Trim()
if (-not $remotes) { throw 'No Git remote configured. Add your GitHub origin first.' }
Write-Host "GATEMAN auto-sync active: branch '$branch', interval $IntervalSeconds seconds. Press Ctrl+C to stop." -ForegroundColor Green
Write-Host 'Only Git non-ignored files are considered. Review .gitignore; never store secrets in the repository.'

while ($true) {
  try {
    # Stage changes; .gitignore excludes local secrets and build artefacts.
    Invoke-Git @('add', '-A')
    $changes = (& git status --porcelain)
    if ($LASTEXITCODE -ne 0) { throw 'git status failed.' }
    if ($changes) {
      $stamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
      Invoke-Git @('commit', '-m', "Auto-sync: $stamp")
      Invoke-Git @('push', 'origin', $branch)
      Write-Host "[$stamp] Changes committed and pushed." -ForegroundColor Green
    } else {
      Write-Host "[$(Get-Date -Format 'HH:mm:ss')] No changes to sync."
    }
  } catch {
    Write-Host $_ -ForegroundColor Red
    Write-Host 'Sync will retry after the next interval. Fix the Git/authentication/conflict issue if it persists.' -ForegroundColor Yellow
  }
  Start-Sleep -Seconds $IntervalSeconds
}
