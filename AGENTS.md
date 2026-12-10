# Flavours by Gurpreet: Cake & Dessert Studio Website

These rules apply to every task in this repository. Read this whole file before every task.

## How you are being run
- You are running **unattended**. Nobody will answer questions. Never stop to ask. When something is unclear, choose the most reasonable option, keep going, and write the decision in `DECISIONS.md` (one line per decision, with the task number).
- Tasks arrive one at a time from `prompts/01-*.md` … `prompts/07-*.md`. Before starting a task, read `PROGRESS.md` to see what earlier tasks built. When you finish, append a short section to `PROGRESS.md`: task number, what was built, files touched, anything not verified.
- Never delete or rewrite `AGENTS.md`, `START_HERE.md`, `KICKOFF_PROMPT.md`, `prompts/`, `run-all.sh`, `run-all.ps1`, `logs/` or `.codex-progress`.
- Do not break anything built by an earlier task.

## Goal
A new, premium, motion-rich website for **Flavours by Gurpreet**, a Pune cake and dessert studio (custom cakes, wedding cakes, cheesecakes, macarons, tarts, cupcakes, all baked fresh to order). It replaces their current site (flavoursbygurpreet.com, a basic template). It must feel like an award-winning editorial food brand, make people hungry, and turn visitors into WhatsApp orders, custom/wedding cake enquiries and studio visits. **It is a cake and dessert store, not a restaurant**: no table reservations, no dine-in language.

## Design references (take the feeling, never copy code, text or images)
1. **Balans Kitchen (main visual reference)**: warm cream/beige backgrounds, very elegant thin high-contrast **italic serif** headlines split across the screen with **thin horizontal rules between words** ("Baked — fresh — to order"), headlines that mix light italic serif with a bold sans word, full-bleed food photography under a soft dark overlay, image sliders with **clip-path wipes** and thin arrow controls, a **circular monogram logo with a small dot orbiting it** that is used in the loader and as a transition element, a **grid of photos that collapses into the monogram**, giant **outlined (stroke-only) type** over dark photos, sticky sections, horizontal scroll with parallax, quiet and luxurious motion.
2. **Qissa (structure and storytelling)**: numbered full-screen menu overlay (00 Home … 06 Contact), hero with eyebrow + big title + two buttons + "Begin the story" scroll cue, Our Story with a pull quote, a "Masterpieces" image carousel, a scrolling keyword ticker separated by ◆, category card grid, signature item cards, a stats strip, reviews, a feature section with "Enquire now", two choice cards, and a big wordmark footer with hours. Deep navy velvet and brass gold mood for dark sections.
3. **Diodona (warm editorial clarity)**: warm off-white `#F7F5F1`, kicker → H1 → subtitle → text links, intro blocks of three, spaces/locations each with a big photo, a short founder section with three photos, FAQ, ordering via phone/WhatsApp/email.

## Stack (use exactly this)
- Latest stable **Next.js (App Router)**, React, **TypeScript strict**. Follow the conventions of the INSTALLED version; check its docs in `node_modules/next/dist/docs` or the package README before using file conventions or APIs you are unsure of.
- Latest stable **Tailwind CSS**.
- **GSAP** + `@gsap/react` (`useGSAP`) with **ScrollTrigger**, **SplitText** and **Flip** for scroll-driven, text and layout-morph animation (all GSAP plugins are free).
- **`motion`** (import from `motion/react`) for component enter/exit, layout and gestures (overlays, modals, tabs, drawers).
- **`lenis`** smooth scroll, synced with ScrollTrigger (`lenis.on('scroll', ScrollTrigger.update)`, GSAP ticker drives `lenis.raf`).
- **`lucide-react`** icons; small inline SVGs for WhatsApp, Instagram, Facebook, Zomato.
- **`react-hook-form` + `zod`** for forms.
- Fonts via `next/font/google`: **Cormorant Garamond** 300/400/500 + italics (display serif), **Manrope** 400/500/600/700 (UI, body and the bold sans words inside headlines).
- No other dependencies unless you state why in `DECISIONS.md`.

## Brand
- Name: **Flavours by Gurpreet** (British spelling "Flavours", always). Monogram: **FG** inside a thin circle. Wordmark: "FLAVOURS" in Manrope 600 tracked .3em with "by Gurpreet" in Cormorant italic.
- Existing line from their site: **"Handmade with love"**. Tagline for the new site: **"Sweet delights, baked fresh to order."**
- Palette (CSS variables + Tailwind theme):
  - `--cream` `#F3EEE6` (main background, Balans beige)
  - `--ivory` `#FAF7F2` (cards, alternate sections)
  - `--espresso` `#231A15` (main ink)
  - `--cocoa` `#5A4136` (secondary text)
  - `--velvet` `#0E1530` (dark sections, Qissa navy)
  - `--brass` `#B08D57` (gold accents, rules, the orbit dot, focus rings)
  - `--blush` `#E9C9C3` (soft accent)
  - `--berry` `#8E2C48` (small highlights only, e.g. "Bestseller")
- Typography:
  - `.display`: Cormorant Garamond 300, italic for most headlines, line-height .95, tracking −.01em, sizes up to `clamp(48px, 9vw, 168px)`.
  - `.display-bold`: Manrope 700 used for one emphasised word inside an italic headline (e.g. "*Your next* **celebration**").
  - `.label`: Manrope 600, uppercase, tracking .28em, 11–13 px, often preceded by a number ("01 — OUR STORY").
  - Body: Manrope 400, 16–18 px, line-height 1.65, `--cocoa`.
  - `.outline-type`: giant Manrope 800 or Cormorant 500 text with `color: transparent; -webkit-text-stroke: 1px rgba(250,247,242,.55)`.
  - `.rule-split` headline pattern: words on one line separated by thin 1 px `--brass` or `--espresso` rules that draw in (scaleX 0 → 1) as the words reveal.
- Imagery: warm natural light, soft shadows, close-up cake textures (cut slices, glossy cheesecake tops, macaron stacks, piping, wedding tiers), lots of negative space, dark-overlay full-bleed hero shots. Never cheesy clip art.

## Business facts (the ONLY facts you may state)
All live in one file, `src/config/site.ts`:
- Name: Flavours by Gurpreet. Pune-based cake and dessert studio. **Since 2016.** Founder: Gurpreet.
- Every cake is **handmade and baked fresh to order**.
- Products: custom cakes, wedding cakes (including tiered), cheesecakes (**their bestseller**), macarons, tarts, cupcakes, dessert jars (e.g. Red Velvet cream cheese jar), chocolate truffle cakes, brownies.
- Services: online ordering, takeaway, delivery in Pune (areas and fees not published: never state them).
- Locations:
  1. **Home studio**: 18D, Kohinoor Planet Society, near Spicer School, Aundh, Pune 411007.
  2. **The Pavilion Mall, Senapati Bapat Road, Pune** (unit number and hours unknown: show only what is known; log it in `DECISIONS.md` as "to confirm").
- Phone: **+91 95525 69517**. Email: **flavoursbygurpreet@gmail.com**.
- WhatsApp: their current site links to `https://wa.link/unnlfo`. For prefilled messages use `https://wa.me/919552569517?text=…` (assumes the phone number is on WhatsApp: log "confirm WhatsApp number" in `DECISIONS.md`). Keep `whatsappShortLink: 'https://wa.link/unnlfo'` as a fallback.
- Hours (home studio): **11:00 am – 7:00 pm**; days not published, so show "Daily, 11 am – 7 pm (please call to confirm)" and set `hoursConfirmed: false`.
- Instagram `https://www.instagram.com/flavoursbygurpreet/`, Facebook `https://www.facebook.com/flavoursbygurpreet`, Zomato `https://zoma.to/r/18482180`.
- **Unknown, never invent**: prices, Google rating, review count, number of cakes sold, awards, team members, eggless availability (their site does not mention it; show eggless only as a question to ask, e.g. a toggle labelled "Prefer eggless? (ask us)"), delivery areas, the Pavilion unit and hours.
- Reviews: `site.reviews = []` until the owner pastes real ones. Never write review text. Stats strip uses only true stats ("Since 2016", "Baked fresh to order", "2 locations in Pune", "100% handmade").

## Prices
Their site lists no prices. Store realistic sample prices in content files (Pune premium range: cheesecake slice ₹220–320, macaron box of 6 ₹480–650, 1 kg celebration cake ₹1,400–2,600) but **hide all prices while `site.pricesConfirmed === false`** (default). In that state product cards show "Price on request", the order list sends items without totals, and estimates in the custom builder are hidden. Flipping the flag to `true` shows every price with `formatINR`.

## Images
Priority for every image slot:
1. **Owner photos** in `public/images/user/` (same file name as the slot) always win.
2. **Free stock photos** (Unsplash / Pexels free licence only, never Unsplash+). If you have network or web search, find matching photos, download to `public/images/stock/` as `.webp` (via `sharp`, max 2400 px, quality 82) and list source + photographer in `public/images/CREDITS.md`. Keep one consistent warm, editorial look.
3. **Designed fallback**: a cream/blush tile with the item name in `.display` italic, a faint FG monogram and a thin brass frame. Never a grey box or broken image.
- One manifest `src/content/images.ts` (slot id, alt, category, user path, stock path, credit, width, height); every component reads through `getImage(slotId)` and `<SmartImage>` (built on `next/image`, falls back on error).
- Keep `public/images/IMAGES_NEEDED.md` up to date (slot, exact file name, ideal size, what to shoot, status) so the owner can replace stock with real photos of their cakes, the studio and Gurpreet.
- Hero and section videos: optional `public/video/user/*.mp4`; if absent use image slides. Never hotlink.

## Site map
- `/` Home (built in tasks 02–04)
- `/menu` The collection: all categories and items
- `/cakes/[slug]` Individual cake / product pages
- `/custom-cakes` Custom cake designer + enquiry
- `/wedding-cakes` Wedding cakes feature + enquiry
- `/gallery` Masonry gallery + lightbox
- `/about` Our story (Gurpreet, since 2016, handmade)
- `/contact` Two locations, hours, how to order, FAQ
- custom `not-found`
Until a page exists, hide links to it. Enable them in the task that builds it. Navigation numbering (Qissa style): 00 Home, 01 Menu, 02 Custom Cakes, 03 Wedding Cakes, 04 Gallery, 05 Our Story, 06 Contact.

## Motion principles
- Quiet luxury: slow, smooth, confident. Default reveal ease `expo.out` / `cubic-bezier(0.22, 1, 0.36, 1)`, 0.9–1.4 s; image wipes `power4.inOut`, 1.1 s.
- Signature moves used across the site: (a) italic headline lines rising out of a mask with rules drawing between words; (b) clip-path image wipes (`inset(0 100% 0 0)` → `inset(0)`, or circle reveals from the monogram); (c) slow image scale 1.15 → 1 on reveal; (d) the orbiting brass dot on the monogram ring; (e) parallax on full-bleed photos (`yPercent` ±12, scrubbed).
- Animate only `transform`, `opacity`, `clip-path`, `filter`.
- No flash of unstyled content: hide reveal targets only after JS is ready (`html.js-ready` class), never with server-rendered inline `opacity:0`.
- **`prefers-reduced-motion: reduce`**: no Lenis, no pinning, no parallax, no loops, no loader animation, no custom cursor; use instant or 150 ms fades. Everything stays usable.
- Clean up every GSAP context, ScrollTrigger and rAF loop on unmount.

## Quality bar
- Mobile first (most customers are on phones in Pune). Test 360, 390, 768, 1024, 1440, 1920 px. No horizontal scroll.
- Server Components by default; `"use client"` only where needed.
- Accessible: landmarks, one `h1` per page, keyboard support, visible brass focus rings, WCAG AA contrast (thin italic text must be large enough to pass; never put 300-weight text below 20 px), alt text, focus traps, `Esc` closes overlays.
- Performance: LCP image `priority`, correct `sizes`, fonts `display: swap`, no layout shift. Target Lighthouse ≥ 90 (mobile).
- No TODOs, lorem ipsum, dead buttons, fake handlers or stray `console.log`.
- Runs with **zero** external keys or services. `.env.example` complete (`NEXT_PUBLIC_SITE_URL`).
- Indian English spelling in copy ("flavour", "colour", "personalised").

## Output rules (every task)
1. Create and edit files directly with complete contents.
2. Run `npm run lint`, `npx tsc --noEmit`, `npm run build`. Fix every error you caused. If something cannot run (e.g. no network), say so in `PROGRESS.md`.
3. If you can, look at the result in a browser or headless screenshot at 390 px and 1440 px and fix what looks wrong. Say whether you could.
4. Update `PROGRESS.md`, `DECISIONS.md`, `public/images/IMAGES_NEEDED.md`.
5. End your final message with: files changed (paths), commands to run, anything not verified.
