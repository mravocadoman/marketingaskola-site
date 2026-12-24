# Every entry in docs/notes, by title

## seo-content.md: SEO, blog, articles, answer engines

- Article typography and content defects Blog posts came out of WordPress with raw `<h2 id="1">` HTML, and markdown-it does not parse inline markdown in…
- The article column is 720px, and the left rail must be `1fr` (9 Sep 2026) Owner:
- The type audit had a blind spot (found 21 Aug 2026) The first pass reported "10 distinct sizes, 0 indistinguishable pairs".
- Second pass — SEO, sharing, performance, privacy (2 Sep 2026) An audit of the built site found a handful of things that would have broken at the domai…
- Latvian polish through the OpenAI API (5 Sep 2026) Owner:
- The 2026/2027 blog rewrite pass (in progress) Owner:
- The how-to post, and four procurement facts (14 Sep 2026) `/cenu-aptauja-liaa/` (category `marketinga-strategija`) is the cluster's search entry:
- Offers reshaped after the rules check (17 Sep 2026) LIAA's regulation and FAQ were re-read on 17 Sep 2026 (details in CONTENT-RULES.md), and the owner…
- Answer engines:

## design.md: Look, layout, motion, imagery, motifs, hero, header

- Sections had to separate, and the page was too dark (3 Oct 2026) Owner:
- The monitor that catches it (2 Oct 2026) `npm run check:uptime` / `.github/workflows/uptime.yml`, daily at 05:17 UTC.
- v7 "alive":
- Section headers are top-aligned (9 Oct 2026) Owner:
- Smaller fixes the same day - **`.audio-embed`** for Spotify:
- The homepage hero is real work (9 Oct 2026) Owner:
- Phones have their own reel, horizontal, under the headline (9 Oct 2026) Owner:
- Two surfaces:
- Imagery pipeline (generated brand artwork) Every non-photographic image on the site is generated flat brand artwork.
- Team photographs — brand accents YES, new people NO History, so nobody relitigates it:
- Marks and white-slab artifacts `.img--card` (`background:#fff`) is **deleted**.
- Client / partner logos `npm run logos` → `tools/normalize-logos.mjs` rebuilds `src/img/logos/`.
- Motion (src/js/main.js) Reveal-on-scroll, ledger stat **counters** (count up preserving "1M", "75 000", "36,34" formatting — the `.sfx` span is left u…
- Type scale (21 Aug 2026) `npm run type:audit` resolves every font-size in the stylesheet at 390 / 768 / 1440px and reports how many distinct sizes exi…
- One reading pattern per page (8 Sep 2026) Owner, relaying a friend:
- Geometry — SQUARE, one decision (21 Aug 2026) The stylesheet had **seven** corner treatments at once:
- The topbar is a CYAN strip and it sticks (7 Sep 2026) Owner:
- Header and nav (21 Aug 2026) - Brand mark **148px** desktop / 132px under 1020px (was 176px).
- Homepage hero backdrop — drifting dots (21 Aug 2026) — RETIRED 14 Sep 2026 **History only.** The dots were retired when the homepage got a pieces moti…
- Homepage and service tiles — imagery pass (3 Sep 2026) Owner:
- Two artwork languages, settled 5 Sep 2026 After a long exploration the owner settled on two — and only two — treatments.
- No background decoration on the dark infographics (5 Sep 2026) `DARK_INFO_SUFFIX` used to ask for a faint construction layer behind the content:
- Images must carry content (4 Sep 2026) Owner:
- Whole-card links (5 Sep 2026) Owner:
- Motion on inner pages (4 Sep 2026) Owner:
- Service page heroes are LIGHT — SUPERSEDED, see below (9 Sep 2026) Owner:
- The selector trap this exposed, and it will bite again `.paper .page-hero .chip a { color:
- The dark infographics are HTML + SVG now, not pictures (9 Sep 2026) Owner:
- Blog posts have the same two-column header (9 Sep 2026) Owner:
- Course pages have headers too, and in-page motifs animate on scroll (9 Sep 2026) Owner:
- Motifs are TRACED from the original artwork, never redrawn (9 Sep 2026) — HISTORY:
- Four things that had to be got right, all found by measuring - **Draw order is grey, then off-white, then cyan, largest first.** That is both correct…
- The gate, and why pixel agreement alone is not one **`tools/verify-motifs.mjs` decides what ships.** It renders each trace against its raster and appl…
- It is also lighter, which was not the point but is worth knowing Gzipped, a traced motif is roughly **a sixth** of the raster it replaced, and it cost…
- Why the sixteen cannot be rescued, so nobody retries it They are not slab compositions.
- The gate RUNS now, and a photograph is never traced at all (10 Sep 2026) Owner, with two URLs:
- Tiles:
- PIECES — every post header is its own cover, split by its own objects (10 Sep 2026) Owner, after trace → still → trace → tiles in one day:
- ONE SYSTEM (11 Sep 2026) Owner:
- Homepage header and the tempo knob (14 Sep 2026) **The hero artwork described here is SUPERSEDED (9 Oct 2026):
- Hero motifs are inline SVG that assemble part by part (9 Sep 2026) Owner:
- /video-reklama/ actors:
- No white slabs:
- Hero artwork is FRAMELESS — ground-matching now only for rasters (9 Sep 2026) Owner:
- Motion The figure joins the hero cascade that already existed rather than introducing a new device:
- Ground-matching is scoped by FRAMELESS, not by "is it a raster" (10 Sep 2026) `.hero-media` is `border:
- The underscore trap in build-motifs (fixed 10 Sep 2026) `build-motifs.mjs` read the cover out of front matter with `/^image:\s*"\/img\/gen\/([a-z0-9-]…
- A dark motif needs ~35-45% ink — applies to RASTER motifs only (9 Sep 2026) Owner:
- Service heroes carry artwork now (9 Sep 2026) Owner:
- Artwork and placement Three new `default`-style slots (`hero-liaa-eksports`, `hero-eksporta-materiali`, `hero-eksporta-partneri`), ground-matched and…
- Two corrections the owner made on day one (12 Sep 2026) **"var atgriezties atpakaļ" was a pleonasm** - *atgriezties* already carries "back" - and it a…
- "More like an agency":

## forms-leads-crm.md: Forms, lead magnets, newsletter, CRM, n8n, public tenders

- WhatsApp entry point (2 Sep 2026) `.wa-float` in `base.njk` is a fixed click-to-chat link to `wa.me/37126673384` with a prefilled Latvian message nami…
- Forms — hand-coded, MailerLite (21 Aug 2026) **SUPERSEDED on 14 Sep 2026:
- MailerLite objects (created 21 Aug 2026, account 1475) | what | name | id | | --- | --- | --- | | group | Web — kontaktforma | `196419625361082354` |…
- Forms go to n8n and our own table (14 Sep 2026) Owner:
- Newsletter:
- Lead magnet:
- The lead form goes to two places, and neither waits for the other **Superseded 14 Sep 2026:** MailerLite is out, and the one workflow saves the lead f…
- One lead magnet, marketing automation, public reviews (11 Oct 2026) Owner:
- Iepirkumu radars:
- Client CRM (3 Nov 2026) Owner:

## offers-courses.md: Services, prices, courses, offers, portfolio cases, landing pages

- Less text:
- Case-study videos on /video-reklama/ (21 Aug 2026) `.video-embed` carries the aspect ratio of the **actual file**, via `--ar` (default `16 / 9`, `.vid…
- Information architecture (21 Aug 2026) `npm run content:inventory` dumps every page's title, description, headings and CTAs plus the post list and cat…
- AI and automations service (21 Aug 2026) **Moved 11 Oct 2026 to `/marketinga-automatizacija/`** and refocused on marketing automation - see "One lead…
- IA change — courses simplified, products retired (3 Sep 2026) Owner:
- Course pages (rebuilt by hand, 19 Aug 2026) `meta-reklamas-kurss`, `seo-kursi`, `tiktok-kursi`, `digitala-marketinga-kursi` use the course-sales layou…
- Third course, LIFT retired, fine print shrunk (4 Sep 2026) **`/google-ads-kurss/` is a full course page**, built on the Meta page's structure (hero →…
- Three courses, three non-clashing slots (4 Sep 2026) Owner set the pattern:
- Offers pass (7 Sep 2026) — prices are data, the ladder has one name per rung Owner:
- Portfolio cases share one shape (14 Sep 2026) Owner, on Starfleet Portraits:
- /video-reklama/:
- LIAA export-grant cluster (12 Sep 2026) Three pages selling into the **MVU eksporta atbalsta darbību plāns**, which reimburses 60% of eligible export-…
- The quote PDF `npm run quote -- --offer=materiali --client="SIA X" --regnr=...
- Two lead magnets, one engine (12 Sep 2026) **SUPERSEDED 11 Oct 2026:
- Persuasion pass, real visuals, the website service (10 Oct 2026) Owner:
- Services pass:
- Websites with AI:
- Google Ads:
- Team cards, no frames on cutouts, course reasons grid (4 Nov 2026) - **A cutout portrait never sits in a bordered box.** Owner:

## social.md: Social media pipeline and LinkedIn videos

- Social media pipeline (started 11 Oct 2026) The plan, the decisions and the open questions are in `docs/social-pipeline.md`.
- Motion videos for Rihards's LinkedIn lead magnets (14 Oct 2026) `tools/record-html.mjs` renders an HTML scene to a 20 s 4:5 MP4 frame by frame (tempo…

## deploy-ops.md: Deploy incidents, caching, links, migration from WordPress

- A red deploy usually still shipped — check WHICH step died (8 Sep 2026) `deploy.yml` goes red often, and the run's status on its own tells you nothing…
- A cached 304 took the homepage down for a week (2 Oct 2026) Owner:
- Repaired links (were broken on the old WordPress site too) All links that 404'd on the live WordPress site have been repointed (19 Aug 2026, redesign…
- Migration pipeline (only needed if re-importing from WordPress) ```bash node tools/extract-wordpress.mjs <mirror-dir> <extract-dir> # Divi HTML -> out…
