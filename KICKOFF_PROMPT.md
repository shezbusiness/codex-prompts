Paste everything below the line into Codex (ChatGPT → Codex, Codex app, or the Codex CLI) as ONE message, with this repository selected. You do not need the run-all script when you use this.

---

You are building the new website for Flavours by Gurpreet (Pune cake and dessert studio) in this repository. I am away and nobody can answer questions, so work completely unattended from start to finish.

1. Read `AGENTS.md` fully. Its rules apply to everything you do.
2. Then carry out the seven task files in order, one at a time, each to completion before starting the next:
   1. `prompts/01-foundation.md`
   2. `prompts/02-intro-hero-story.md`
   3. `prompts/03-cake-stand.md`
   4. `prompts/04-home-sections.md`
   5. `prompts/05-menu-products-order.md`
   6. `prompts/06-custom-wedding-gallery-about-contact.md`
   7. `prompts/07-polish-seo-qa.md`
3. For each task: read the file, create every folder and file it needs, build everything it asks, run lint, typecheck and production build, fix all errors, update `PROGRESS.md` and `DECISIONS.md`, commit with the message `feat: <task file name>`, then immediately start the next task. Never stop between tasks and never ask me anything; make the most reasonable decision and write it in `DECISIONS.md`.
4. If you run low on context or time, re-read `AGENTS.md` and `PROGRESS.md` to find your place and continue with the next unfinished task.
5. If part of a task cannot be done (for example no internet for photos), finish everything else, record what is missing in `PROGRESS.md`, and move on.
6. When all seven are done, reply with: a short summary per task, how to run the site (`npm install`, `npm run dev`), the list of details still marked "to confirm" in `src/config/site.ts`, and anything you could not verify.

If you stop before task 07 is finished, I will reply "continue": then pick up at the next unfinished task in `PROGRESS.md`.
