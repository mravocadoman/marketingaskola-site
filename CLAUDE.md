# marketingaskola.lv — static site (migrated off WordPress)

Owner: Rihards (rihards@marketingaskola.lv). Latvian-language digital marketing
agency site, migrated from WordPress/Divi on 19 Aug 2026 by crawling the live
site and rebuilding it as an Eleventy static site. Content was copied verbatim;
the design system (Roboto/Roboto Condensed, cyan #03c3f8, navy #00152c) mirrors
the original.

## Where the notes are (read this first)

This file is loaded into every session, so it holds only what every session needs. Everything else moved
word for word to `docs/notes/` on 2026-12-24 ("§" references in old text point there now).

**Before you change or diagnose anything, read the topic file for that area, and grep the rest:**
`grep -rn "<function, table, page or order>" docs/notes/`. The entries exist because the same mistake was made before.
`docs/notes/INDEX.md` lists every entry by title.

| File | What it covers |
|---|---|
| `docs/notes/seo-content.md` | SEO, blog, articles, answer engines |
| `docs/notes/design.md` | Look, layout, motion, imagery, motifs, hero, header |
| `docs/notes/forms-leads-crm.md` | Forms, lead magnets, newsletter, CRM, n8n, public tenders |
| `docs/notes/offers-courses.md` | Services, prices, courses, offers, portfolio cases, landing pages |
| `docs/notes/social.md` | Social media pipeline and LinkedIn videos |
| `docs/notes/deploy-ops.md` | Deploy incidents, caching, links, migration from WordPress |

**New lessons go in the topic file, not here.** Add a line here only if every session needs it. Keep it under 40 KB.

## Stack and layout

- **Eleventy 3** (Nunjucks templates), no client framework, one plain CSS file.
- **Design system v5 "ledger" — DARK-FIRST** (19 Aug 2026, owner: "not a fan
  of the white background at all"). **OWNER RULES: no gradients ever; no
  white/light page backgrounds; WCAG-safe contrast; generous scale — never
  shave section padding to fit content.**
  ONE canvas, **black `#000000`** (owner, 30 Dec 2026; it was navy `#020d1c`), plus ONE
  lighter band surface `--band` `#1f1f1f` for alternate sections (3 Oct 2026, see "Sections had to separate" below).
  Those are the only two page grounds; nothing else changes background. Cards `#0e0e0e` + mandatory 1px `rgba(255,255,255,.08)`
  hairline; `#181818` for inputs/hover fills/inset wells; depth = hairlines,
  NEVER box-shadows or glows (relaxed 9 Oct 2026 for HARD, unblurred offsets
  on hovered and clickable things only - see "v7 alive" below). Three text tiers ONLY: headings `#ffffff`,
  body `#c9d8e8`, muted `#8ba3bd` (the floor — nothing dimmer ever carries
  text; no opacity-faded text or logos; no font weight <400).
  **Cyan budget** (≤5% of any viewport, never as heading color/background
  wash/border-at-rest/mass icon tint): primary CTA fill (ONE per viewport),
  eyebrow index+tick, stat suffixes + at most one full numeral per page
  (course price), inline links + active nav, focus ring, featured panel's
  2px top bar + corner ticks, hero h1 terminal period.
  Devices: indexed dossier eyebrows (`.eyebrow` + `<span class="idx">01</span>`,
  rule flexes to edge inside `.sec-head`), collapsed hairline grids
  (`.hgrid.hgrid--3 > .cell` with `.cell-idx`), ledger stats (`.stats`/`.stat`
  with `.num` + cyan `.sfx`, `.stats--row` horizontal), evidence `.panel`
  (cyan top bar + corner ticks — max 1-2 per page), unboxed `.steps`,
  hairline `.testimonial` columns, `.cta-band` (the ONE `#0e0e0e` full-bleed
  band per page), boxed `.cta` panel for inner pages. Buttons: cyan fill +
  black text, radius 4px, hover `#45d4fa` (since 9 Oct 2026 it also lifts
  onto a hard white offset - see "v7 alive"; still no glow);
  `.btn--ghost` white 0.32 border. `.form-embed` stays a WHITE document card
  (Tally renders dark text — deliberate exception). `.sec--dark`/`.sec--soft`
  are deprecated no-ops (transparent). Type scale is large on purpose: hero
  ~96px desktop, sections clamp(6rem,10vw,10rem).
  **Striped and boxed sections were proposed again on 2 Oct 2026 and rejected
  again** (owner, shown a working preview: *"yeah i dont like it"*). The
  proposal alternated section backgrounds, inset every other section behind a
  1px border with the panel's cyan corner ticks, and removed the section
  hairlines. Two things worth keeping from the exercise: the stripe half never
  worked at all, because it referenced an undefined `--band` token, and
  `:nth-of-type` counts `<section>` elements rather than `.sec`, so which
  sections got the treatment depended on element position and flipped whenever
  one was added. Build a preview before arguing about a look like this; it took
  one build and one screenshot to settle.

- **The header is DARK and must stay dark** — the brand logo
  (`src/img/logo.png`) is white artwork, invisible on light backgrounds.
  Likewise the client logos (`*-grey.png/webp`) are light grey: only show
  them on navy sections (`.logo-row` sections are flipped to `sec--dark`).
- **Images**: every raster has a `.webp` twin (`tools/optimize-images.mjs`,
  max 1600px q78; 33.5 MB → 4.9 MB). Body markup references `.webp`; front
  matter `image:` keeps the original png/jpg for og:image link previews
  (templates display it via the `webp` filter). New images: drop the original
  in `src/img/...`, run the optimizer, reference the `.webp`.
- `src/pages/*.html` — the 19 site pages. Front matter + plain HTML sections.
  Section conventions: `.sec` (white), `.sec--soft` (light blue-gray),
  `.sec--dark` (navy + glow), `.sec--hero` (home/landing hero; optional
  `style="--bg:url('...')"` photo) with `.row .cols-N > .col` grids inside.
  Components: `.btn`/`.btn--ghost`/`.btn--sm`, `.blurb` (+`.card-icon`),
  `.testimonial`, `.faq` (`<details>`), `.cta`, `.divider`, `.eyebrow`,
  `.stats`/`.stat`, `.steps`/`.step`, `.marquee` (logo strip), `.post-grid`,
  `.team-card`, `.contact-card`, `.page-hero`.
- **Inner-page heroes come from front matter**: `heroTitle`, `heroSub`,
  `heroChip` (rendered by `page.njk` as `.page-hero`). Added in bulk by
  `tools/upgrade-pages.mjs`, which also de-duplicated first in-body headings.
- `src/posts/*.md` — the 31 blog posts, Markdown + front matter
  (title, description, date, image, categories, permalink).
- `src/_includes/` — `base.njk` (head/topbar/header/nav/footer), `page.njk`,
  `post.njk`. Nav and contact data live in `src/_data/site.json`.
- `src/_data/categoryList.json` — blog categories (slug, name, post slugs).
  **Do not rename to `categories`** — that collides with per-post front matter
  under Eleventy's data deep-merge (was a real bug).
- `src/css/style.css` — the whole design system, tokens in `:root`.
- `src/img/YYYY/MM/…` — all images, mirrored from wp-content/uploads.
- `tools/` — the migration pipeline (see below) and `serve.cjs` (local static
  server for `_site`), `check-site.mjs` (link + content integrity checker).
- `archive/wordpress-mirror/` (and the identical `wordpress-mirror.zip`) — raw
  HTML of every page as WordPress served it on 19 Aug 2026. The design/content
  reference if anything is ever in doubt. The loose copies used to sit in the
  repo root; they moved on 2 Sep 2026.

## Cloud sessions

At claude.ai/code, pick the environment **websites** and this repository. The packages install by themselves at the start
(`.claude/hooks/cloud-setup.sh`). A merge to `main` publishes, the same as from the Mac.

- **Not there:** the owner's signed-in Chrome, anything under `~/` (the Obsidian vault, personal rules and skills) and the keys. A job
  that needs one of them belongs on the Mac: say so instead of working around it.
- **Latvian text** goes through the `latvian-writing` skill. If the session does not have it, do not merge Latvian copy: leave the pull
  request open for a pass on the Mac.
- **This repository is public.** Never commit a key, a personal rule or anything private.
- Push early: an idle cloud machine can be taken away with unpushed work on it.

## Commands

```bash
npm run build     # eleventy -> _site/
npm run serve     # node tools/serve.cjs  -> http://localhost:8385 (serves _site)
npm run check     # link integrity + thin-page check over _site
npm run check:mirror  # + text coverage vs archive/wordpress-mirror (the WP render)
npm run derived   # og:image twins, default social image, favicon.ico, author thumb
```

## Deploy

`.github/workflows/deploy.yml` routes every push to `main`:

- **SiteGround (production, https://marketingaskola.lv)** when the `SG_HOST`,
  `SG_USER`, `SG_SSH_KEY`, `SG_PATH` secrets exist: build, `npm run check`,
  `rsync --delete` over SSH into the web root, then `npm run check:live`
  (`tools/check-live.mjs`) smoke-tests the live site from its sitemap.
  `src/.htaccess` ships with the build: https + no-www, the WordPress-era
  301s, `/feed/` → `/feed.xml`, old `/wp-content/uploads/` → `/img/`,
  410 for `/wp-admin` & co, cache lifetimes, security headers.
- **GitHub Pages (preview)** otherwise, or on `workflow_dispatch` with
  `target=pages`: `PATH_PREFIX=/marketingaskola-site/` + `PREVIEW=1` (noindex).

**Live on SiteGround since 3 Sep 2026.** The cutover was a folder swap over
SSH; the WordPress install is still on the server as
`public_html_wordpress_2026-09-02` for rollback (delete it once confident).
The workflow flushes SuperCacher's dynamic cache after every upload through
the server-side CLI (`site-tools-client domain-all update id=1 flush_cache=1`
over SSH) — without it nginx kept serving the previous HTML. SiteGround's
bot challenge (`protect_captcha`) answers datacenter IPs such as GitHub
Actions runners with a 202 page, so the workflow verifies the upload over
SSH and treats a challenged HTTP smoke test as a warning; `npm run check:live`
and `npm run test:mobile` from a normal network are the real checks. GitHub
Pages still hosts the noindex preview (`workflow_dispatch`, target=pages).
The full checklist (backup, SSH key, secrets, first deploy, cache flush,
Search Console, rollback) is in `docs/siteground-cutover.md`. DNS
already points at SiteGround and email is on Google Workspace, so the
cutover is a file swap, not a DNS change.

## Tooling gotchas

- **Chrome path**: every headless tool (`screenshot`, `test:nav`, `test:hero`,
  `test:forms`) resolves Chrome through `tools/_chrome.mjs` — macOS, Windows
  and Linux defaults, or `CHROME_PATH=…` to override. They used to hard-code
  the Windows path and silently failed on a Mac.
- `tools/check-site.mjs` rewrote `/` to `\\` when building paths, so on macOS
  every internal link was reported BROKEN. Fixed 2 Sep 2026; `npm run check`
  is trustworthy on all platforms now.

- `tools/screenshot.mjs` — headless Chrome captures. Run it from PowerShell, or
  from Git Bash **with `MSYS_NO_PATHCONV=1`**: MSYS rewrites a leading-slash
  path arg (`/blogs/`) into `C:/Program Files/Git/blogs/`, and the script then
  silently shoots `about:blank` (a blank dark PNG). It resizes the viewport to
  the document height rather than using fullPage, which Chrome returns blank
  for very tall pages, and clips at 15000px.
- Start the preview server as a persistent background process; a server started
  inside a one-shot shell call dies before the next call.

## Copy rules

- **Consultation policy** (owner, 21 Aug 2026 — supersedes the earlier
  blanket ban on the word "bezmaksas"):
  * A **free 20-minute introductory call** ("bezmaksas 20 min iepazīšanās
    zvans") is offered ONLY to prospects who want to work with the agency —
    i.e. people interested in services. Its CTA goes to `/sazinies/`.
  * **Advisory consultations remain PAID**: €90/h, €60/30 min, or a 5-session
    bundle at €370 (owner, 4 Sep 2026 — was €100/h). The prices live in
    `src/_data/booking.json` and the consultation page renders them from
    there, so change them once; prose on other pages is static, so grep for
    the old number too. See `/marketinga-konsultacijas/`. Never advertise free advice/strategy
    sessions, and never call a paid consultation "bezmaksas".
  * Course signup pages may keep "Piesakies bez maksas" — that means the
    *application* is free, not the course.
- **One name per rung (7 Sep 2026).** "Konsultācija" is reserved for the
  PAID product on `/marketinga-konsultacijas/`. The free 20-minute call is
  always "iepazīšanās zvans" — buttons read "Pieteikties iepazīšanās
  zvanam" and go to `/sazinies/`. Never "Pieteikties konsultācijai" on a
  link to `/sazinies/`: the same word was selling two rungs at two prices,
  and a reader who saw "bezmaksas 20 minūšu" forty lines up assumed the
  30-60 min talk was free too.
- **Rihards has worked with 100+ companies** — use 100+ consistently
  (one course page said 50+; that was wrong).
- Stats used on the homepage (10+ gadi, 100+ uzņēmumi, 1M+ € budžeti) come
  from Rihards' own bio on `/sazinies/` — don't inflate them.
- No invented claims, ratings, or star reviews; testimonials are verbatim
  from the original site. Ratings and public reviews come only from the
  Google and Facebook profiles, through `src/_data/reviews.json` (11 Oct 2026).
- **Industry slang is fine; never over-Latvianize (13 Oct 2026).** Owner:
  *"kampaņas optimizācija etc is completely fine in the industry slang; I hate
  super latvianized posts, as I dont ever use them myself."* Natural means
  Latvian sentence shapes, not purist vocabulary: keep optimizācija,
  konversijas, targetings, landing page, remārketings, ROAS, CTR; never coin
  "galamērķa lapa" or "potenciālo klientu šķirošana" (the site says
  "pieteikumi"). Both `social-write-lv.mjs` and `lv-review.mjs` carry this rule
  in their prompts, and lv-review no longer suggests purist replacements. The
  one standing exception is the noun "kreatīvs" (owner objected earlier; it
  stays "reklāmas materiāls" unless he says otherwise).
- **No linguistic jargon in public copy (13 Oct 2026).** The owner, a native
  speaker, had to ask what "kalks" means, so a small-business reader will not
  know it either. Say "vārds vārdā tulkota frāze" or "angliska frāze"; a guide
  may name the term once, explained. The same goes for "divdabis",
  "vēlējuma izteiksme" and the like: name the mistake by its example.
- **No punctuation dashes in visible copy (10 Oct 2026).** Owner: *"remove
  most of the em dashes everywhere which is AI content giveaway."* 242 em
  dashes and spaced en dashes became colons, commas, full stops or
  parentheses, picked per sentence. Unspaced number ranges (`1–2`) are not
  punctuation and stay. `node tools/dedash.mjs --check` lists any that come
  back and exits 1; a dry run (no flag) has an OpenAI model propose fixes into
  a report, and `--write` applies exactly that reviewed set. Its guard rejects
  any proposal that changed a word, a tag or template code, but it cannot
  judge Latvian: about one in ten proposals put a comma where a full stop
  read better, so read the report before writing. **Left on purpose:**
  testimonials and the actors' bios (verbatim), the privacy policy and the
  EU funding notice (legal), the four retired noindex pages, YouTube's own
  video titles in iframe attributes, and image alts / motif `aria-label`s
  (not visible, and the motif labels regenerate from `imagery.json`).

## What was deliberately changed vs WordPress

- The live Instagram feed (Smash Balloon plugin) became a static "Seko mums
  Instagram!" CTA — a static site can't render the feed without an API worker.
- The blog module on the homepage is now a dynamic latest-3-posts loop.
- Related-posts blocks, comment forms and the WP search were dropped.
- RSS feed (`/feed/`) does not exist here (add `@11ty/eleventy-plugin-rss` if wanted).
