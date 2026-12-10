# Flavours by Gurpreet: how to run this pack

| File | What it is |
|---|---|
| `AGENTS.md` | Rules Codex reads before every task: real business details, design style, stack, honesty rules |
| `prompts/01` … `07` | The seven build tasks, done in order |
| `KICKOFF_PROMPT.md` | ONE message that makes Codex do all seven tasks one after another |
| `run-all.ps1` / `run-all.sh` | Optional: sends the seven prompts one by one from your laptop (Codex CLI) |

Before you start (optional, but much better results): put real photos in `public/images/user/`. The file names Codex expects are listed in `public/images/IMAGES_NEEDED.md` after task 01. You can also add them later.

## Option A: ChatGPT → Codex (no terminal)
1. Go to github.com → **New repository** → name it `flavours-by-gurpreet` → Create.
2. On the new repo page click **uploading an existing file**, drag in everything from this pack (keep the `prompts` folder), click **Commit changes**.
3. Open **chatgpt.com/codex**, connect GitHub if asked, and pick the `flavours-by-gurpreet` repo.
4. In the environment settings for that repo, turn **internet access ON** for the agent (it needs it to install packages and download stock photos). Leave the setup script empty.
5. Paste the message from `KICKOFF_PROMPT.md` and send. Codex then works through 01 → 07 by itself, one task at a time, creating all the folders and files.
6. When it finishes, click **Create PR** and merge it. If it stopped early, open the same task and reply **continue**.
7. Deploy: on vercel.com, **Add New → Project → import the repo → Deploy** (free tier is fine).

## Option B: fully automatic on your laptop (Codex CLI)
1. Unzip this pack into an empty folder.
2. Once: `npm i -g @openai/codex` and `codex login`.
3. In that folder run:
   - Windows: `powershell -ExecutionPolicy Bypass -File .\run-all.ps1`
   - Mac / Linux: `bash run-all.sh`
4. Leave it running with the laptop awake and plugged in. Each task is saved as a git commit and logged in `logs/`. If it stops, run the same command again; finished tasks are skipped.
5. When you're back: read `PROGRESS.md`, then `npm run dev` and open http://localhost:3000.

The script runs Codex with `--sandbox workspace-write` and network on, so it can edit files in this folder and install packages without asking you. There are no approval pop-ups. **Mac only:** if network steps fail, replace `--sandbox workspace-write -c sandbox_workspace_write.network_access=true` with `--sandbox danger-full-access` in `run-all.sh` (gives Codex full access to your Mac, so use it only in this folder).

## Things the client must confirm (the site marks or hides them until then)
- That +91 95525 69517 is on WhatsApp (order buttons use it)
- Opening days (site shows 11 am – 7 pm "to confirm")
- The Pavilion unit number and hours
- Prices (hidden as "Price on request" until `pricesConfirmed: true` in `src/config/site.ts`)
- Eggless policy, delivery areas, real Google/Zomato reviews, real photos
