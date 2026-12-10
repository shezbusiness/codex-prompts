#!/usr/bin/env bash
# Runs the 7 Codex prompts one after another, unattended.
# Usage (Mac / Linux / WSL / Git Bash), from inside this folder:
#   bash run-all.sh
# Safe to re-run: finished tasks are skipped (see .codex-progress).

set -u
cd "$(dirname "$0")"
mkdir -p logs

if ! command -v codex >/dev/null 2>&1; then
  echo "Codex CLI not found. Install it first: npm i -g @openai/codex  then run: codex login"
  exit 1
fi

# Codex needs a git repo. Create one if missing.
if [ ! -d .git ]; then
  git init -q
  git add -A
  git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "chore: add Codex prompt pack"
fi

touch .codex-progress

for f in prompts/0*.md; do
  name="$(basename "$f" .md)"

  if grep -q "^DONE $name$" .codex-progress; then
    echo "Skipping $name (already done)"
    continue
  fi

  ok=0
  for attempt in 1 2; do
    echo "=== $(date '+%H:%M:%S')  Running $name (attempt $attempt) ==="
    # workspace-write: Codex can edit files in this folder without asking.
    # network_access=true: lets it run npm install and download stock photos.
    if codex exec \
         --sandbox workspace-write \
         -c sandbox_workspace_write.network_access=true \
         -o "logs/$name.final.md" \
         - < "$f" > "logs/$name.log" 2>&1; then
      ok=1
      break
    fi
    echo "  $name attempt $attempt failed, see logs/$name.log"
  done

  git add -A
  if [ "$ok" = 1 ]; then
    git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "feat: $name" || true
    echo "DONE $name" >> .codex-progress
    echo "  $name finished."
  else
    git -c user.name="Codex Runner" -c user.email="runner@localhost" commit -qm "wip: $name (failed twice)" || true
    echo "FAILED $name" >> .codex-progress
    echo "  $name failed twice. Moving on to the next task anyway."
  fi
done

echo
echo "All tasks attempted. Results:"
cat .codex-progress
echo "Read PROGRESS.md and DECISIONS.md, then run:  npm run dev"
