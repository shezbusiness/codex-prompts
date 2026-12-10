# Runs the 7 Codex prompts one after another, unattended.
# Usage (Windows PowerShell), from inside this folder:
#   powershell -ExecutionPolicy Bypass -File .\run-all.ps1
# Safe to re-run: finished tasks are skipped (see .codex-progress).

Set-Location -Path $PSScriptRoot
New-Item -ItemType Directory -Force -Path logs | Out-Null

if (-not (Get-Command codex -ErrorAction SilentlyContinue)) {
  Write-Host "Codex CLI not found. Install it first: npm i -g @openai/codex  then run: codex login"
  exit 1
}

if (-not (Test-Path .git)) {
  git init -q
  git add -A
  git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "chore: add Codex prompt pack"
}

if (-not (Test-Path .codex-progress)) { New-Item -ItemType File -Path .codex-progress | Out-Null }

Get-ChildItem -Path prompts -Filter "0*.md" | Sort-Object Name | ForEach-Object {
  $name = $_.BaseName
  $file = $_.FullName

  if (Select-String -Path .codex-progress -Pattern "^DONE $name$" -Quiet) {
    Write-Host "Skipping $name (already done)"
    return
  }

  $ok = $false
  foreach ($attempt in 1, 2) {
    Write-Host "=== $(Get-Date -Format 'HH:mm:ss')  Running $name (attempt $attempt) ==="
    Get-Content -Raw $file | codex exec --sandbox workspace-write -c sandbox_workspace_write.network_access=true -o "logs/$name.final.md" - *> "logs/$name.log"
    if ($LASTEXITCODE -eq 0) { $ok = $true; break }
    Write-Host "  $name attempt $attempt failed, see logs/$name.log"
  }

  git add -A
  if ($ok) {
    git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "feat: $name"
    Add-Content .codex-progress "DONE $name"
    Write-Host "  $name finished."
  } else {
    git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "wip: $name (failed twice)"
    Add-Content .codex-progress "FAILED $name"
    Write-Host "  $name failed twice. Moving on to the next task anyway."
  }
}

Write-Host ""
Write-Host "All tasks attempted. Results:"
Get-Content .codex-progress
Write-Host "Read PROGRESS.md and DECISIONS.md, then run:  npm run dev"
