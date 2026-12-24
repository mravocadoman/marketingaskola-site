# SEO, blog, articles, answer engines

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

## Article typography and content defects

Blog posts came out of WordPress with raw `<h2 id="1">` HTML, and markdown-it
does not parse inline markdown inside a raw HTML block — so `**1.** **Heading**`
reached the reader as literal asterisks. `npm run articles:normalize` converts
those to real markdown headings (177 across 31 posts), which fixes the bold and
gives each section a slug anchor instead of `#1`. `withAnchors` slugifies and
`toc` follows, so the table of contents stays correct.

A second cause of literal asterisks: `**Instagram:**Attēlu` cannot close its
emphasis under CommonMark, because the closing run sits between punctuation and
a letter. The normaliser inserts the missing space.

Two scanners, both worth running after any content import:
- `npm run articles:defects` — scans **built** `_site` HTML (not `src`, because
  the failure only appears after the build) for literal markdown, inline
  font-size/colour and leftover WordPress classes. Target: 0.
- `node tools/content-defects.mjs` — scans post source for misplaced FAQ blocks,
  fused words from lost line breaks, duplicated paragraphs, and **non-Latin
  lookalike letters** (a Cyrillic `с` inside a Latvian word passes every
  spellcheck and breaks search; one was caught this way).

**The AI article carried a FAQ about `mārketinga plāns`** that belongs to a
different post, and the splice had swallowed the first word of its own opening
sentence. The same corruption is present in `archive/wordpress-mirror.zip`, so
it is upstream content, not a migration regression. The FAQ moved to
`marketinga-plans.md`, which had none.

## The article column is 720px, and the left rail must be `1fr` (9 Sep 2026)

Owner: *"can you make blog post width slightly bigger"*. Measured before
changing anything, and the finding was not what these notes claimed — they
said 68ch, which had been stale for a while.

`.article-grid` is `1fr minmax(0, 640px) 210px`: an empty left rail, the
reading column, the sticky TOC. **The rail has to be `1fr`, not a length.**
It was `210px`, and `minmax(0, 210px)` is no better — grid hands free space to
every track that can still grow, so the empty rail competed with the reading
column and both stopped short (verified: the measurement did not move at all).
An `fr` track absorbs only what is left *after* the other tracks reach their
growth limits, so the column reaches its 640px cap first and the rail takes
the remainder.

What that was costing, measured at `--container: 1200px` (inner 1104px):

| Viewport | Was | Now |
| --- | --- | --- |
| 1440px | 592px (~70 ch) | 640px (~76 ch) |
| 1280px | 602px | 640px |
| **1100px** | **522px (~62 ch)** | 640px |
| 1020px and below | 640px | 640px |

The 1100px row is the one that mattered: a small laptop got the *narrowest*
column on the site, narrower than the single-column layout a phone gets,
because that width is the squeeze just before the 1020px breakpoint drops the
TOC.

**Raised to 720px later the same day, on the owner's second ask** (*"make blog
text area wider.. I thought I already asked you that"*). That is ~85
characters at the 18px body size, past the classic comfortable measure, and
that is the owner's call rather than an oversight - it has now been asked
twice. Measured at 1440 / 1280 / 1100 / 1020px: a flat 720px with no
horizontal overflow. If it goes wider again, raise the body size with it.

**No rule and no cyan tick above an article `h2`.** One was added earlier the
same day to break up the white column; the owner read it as a *"weird section
break"*. Inside running prose the heading IS the break, and a hairline every
few paragraphs chops the reading. The tick device belongs to eyebrows and
steps, not to body copy.

The text column ends up ~25px left of page centre, because the `fr` rail
absorbs the slack instead of `justify-content` splitting it. That is invisible
in use and is the trade for the width; recentring exactly would need a wider
container scoped to articles.

Side effect worth knowing: in-article infographics render 48px wider, which
helps — their baked-in labels were already marginal at small sizes.

**The table of contents leads on phones and tablets (11 Oct 2026).** Owner:
*"put satura rādītājs directly after the image (on top) for blog posts, instead
of bottom."* Under 1020px the grid is one column, and the `<aside class="toc">`
followed the article in the markup, so it landed after the last paragraph. It
comes first in `post.njk` now; on desktop `.article-body` and `.toc` are both
pinned to `grid-row: 1`, or the auto-placement cursor would drop the article
into a second row under the sidebar. Measured at 1440/1100px (sidebar, same
row, still sticky at 104px) and 900/390px (above the article, no overflow).

## The type audit had a blind spot (found 21 Aug 2026)

The first pass reported "10 distinct sizes, 0 indistinguishable pairs". That was
measured with a broken scan. **A CSS rule immediately preceded by a comment
captures that comment into the selector capture group**, and the
`sel.startsWith('/*')` guard then skipped the entire rule. Six declarations
never got tokenised — `.topbar`, `.footer`, `.toc`, `.article-meta`, `.eyebrow`
and `.btn` — and the audit could not see them to report them either.

All three tools now strip comments from the selector before matching. The real
numbers: **90 declarations, 10 distinct sizes, 0 indistinguishable pairs, zero
raw font-sizes left in the file.** If the audit ever reports fewer than 90
declarations, it has gone blind again.

## Second pass — SEO, sharing, performance, privacy (2 Sep 2026)

An audit of the built site found a handful of things that would have broken
at the domain cutover and a longer list of SEO/performance gaps. Everything
below is in place; the mechanisms live in `eleventy.config.js` unless noted.

**Head and sharing.** `<title>` uses one separator (`… | Mārketinga Skola`;
posts keep the WordPress `seoTitle`). Every page emits og:site_name/locale,
og:image with width/height, Twitter cards, a canonical (dropped on `noindex`
pages), `theme-color`, a web manifest (`src/manifest.njk`), `/favicon.ico` and
an Atom feed link (`/feed.xml`, `@11ty/eleventy-plugin-rss`). Pages without
an `image:` fall back to `site.image` (`/img/og-default.jpg`).

**og:image is always a JPEG.** `npm run derived` (`tools/derived-images.mjs`)
writes a 1200x630 `<name>-og.jpg` next to every front-matter `image:` (the
generated covers exist only as WebP, which WhatsApp/LinkedIn previews still
mishandle) and the `ogImage` filter picks the twin up when it exists. Re-run
it after adding a page image or a cover; the optimizer skips `-og.jpg` files.

**Structured data.** The `schemaGraph` filter builds one JSON-LD graph per
page: Organization + ProfessionalService (address, phone, VAT, socials from
`site.json`), WebSite, WebPage, BreadcrumbList, BlogPosting on articles and
Course on course pages. Breadcrumb parents come from `crumb:` front matter
(`{ label, url }` on service, course and product pages); course facts come
from `course:` front matter (`name, level, hours, price, vatIncluded, mode,
instructor`) copied from each page's own chips — keep them in sync with the
visible price. TikTok has no offer because the page says it is not running.

**Sitemap / robots.** `sitemap.njk` formats `updated` through `isoDate` (it
used to emit raw JS Date strings for 31 posts), category pages are included
(`addAllPagesToCollections: true` on the paginated template — without it only
the first category made it into `collections.all`), and any page with
`noindex: true` in front matter gets `<meta name="robots" content="noindex">`,
no canonical and no sitemap entry (`/vebinars-paldies/`, `/404.html`).

**Assets: only what is referenced ships.** `src/img` holds every original next
to its `.webp` twin, and a blanket passthrough shipped ~37 MB of files no page
used. An `eleventy.after` step now scans the output for `/img/`, `/video/`
and `/fonts/` references and copies just those. `npm run check` is the safety
net: a needed file that nothing references shows up as BROKEN. CSS references
count too (`fonts.css`); the scan reads html/css/js/xml/json/webmanifest.

**Layout shift.** The `imgDims` transform reads every local `<img>` without
width/height and injects the intrinsic size (sharp metadata, cached), so
legacy post images no longer shift the page. Article hero covers carry
`fetchpriority="high"`. Team portraits are lossy WebP now (q84; 1.7 MB became
350 KB across nine files) and `brand-portraits.mjs` verifies the lossless
composite in memory before encoding. The author box loads a 160px thumbnail.

**Fonts are self-hosted** (`src/fonts/`, `src/css/fonts.css`): Google's own
variable woff2 builds of Inter and Space Grotesk, latin + latin-ext (the
Latvian diacritics), four files / 171 KB, `font-display: swap`, the two latin
files preloaded. No more fonts.googleapis.com round trip. `fonts.css` uses
`../fonts/` URLs so the github.io preview prefix works. OFL texts sit beside
the files.

**Embeds.** Five posts carried WordPress lazy-load iframes (`data-src`, no
`src`) that never loaded; they are plain `src` + `loading="lazy"` now, and
every YouTube embed uses `youtube-nocookie.com`. Third-party tool logos in
the AI-tools post are local (`src/img/2026/09/`); two dead affiliate links
point at the vendors' own sites.

**Meta pixel is live too (6 Sep 2026): `3817680101624891`**, in
`site.analytics.metaPixelId`, loaded by the same consent gate as GA4 and never
before "Piekrītu". `consent.js` maps the site's GA4 events onto Meta standard
events — `generate_lead`→`Lead`, `begin_checkout`→`InitiateCheckout`,
`schedule_booking`→`Schedule`, `contact_click`→`Contact` — so one `msTrack`
call feeds both. Verified on the wire: PageView, Lead, InitiateCheckout and
Contact all reached pixel 3817680101624891, and refusing consent loads nothing
from Meta or Google at all.

**Meta CAPI runs through n8n (6 Sep 2026).** The earlier note that CAPI was
impossible here was wrong once the owner pointed at n8n: the missing server is
the n8n Cloud instance they already run. Workflow **"Mārketinga Skola — Meta
CAPI relay"** (`KiiDciCuUsCc3ezc`, personal project) exposes
`POST /webhook/meta-capi`, hashes anything still raw, and forwards to
`graph.facebook.com/v21.0/3817680101624891/events`.

**Both roads share one `event_id`.** `msTrack` mints an id, passes it to the
pixel as `{ eventID }` AND to the relay, so Meta keeps one event rather than
counting the conversion twice. This is the part that silently double-counts if
someone later changes one side without the other.

**Personal data is hashed in the BROWSER**, not in n8n: `consent.js` SHA-256s
email and phone (trimmed/lowercased; phone digits only, per Meta's
normalisation) before the request leaves, so raw identifiers never reach n8n or
its execution logs. Verified against Node's crypto: the browser hashes match
byte for byte. The workflow also has `saveDataSuccessExecution: none` and
routes failures to the shared alert workflow `R9OmXjBXdhYetZkM`.

**The relay is LIVE as of 7 Sep 2026** and verified end to end: a POST to
`/webhook/meta-capi` carrying `x-ms-secret: ms-site-2026` came back
`{"ok":true,"events_received":1}`, and the same request with a wrong secret
dies in the Code node without ever reaching Meta. Three things had to be
fixed, and all three would have kept it dead on their own:

1. **`$env` throws on this instance.** It runs with
   `N8N_BLOCK_ENV_ACCESS_IN_NODE`, so `$env.META_CAPI_SECRET` raised
   `ExpressionError: access to env vars denied` and the workflow died at the
   Code node before the HTTP request. **Never reference `$env` in a Code
   node here** — the shared secret is a literal in the node for that reason
   (it ships in client JS anyway, so it was never authentication).
2. **The credential type has to match the node.** The owner created
   `Mata CAPI Token` as `httpCustomAuth`, while the node was set to
   `httpTemplatedCustomAuth`; n8n will not attach across types, so the node
   silently had no credential. The node is `httpCustomAuth` now.
3. The workflow then had to be published, not merely saved.

**Successful executions are not stored** (`saveDataSuccessExecution: none`),
so an empty execution list after a good request is the expected result, not
evidence of failure. Errors ARE stored and routed to the shared alert
workflow `R9OmXjBXdhYetZkM` — which means every probe with a bad secret
raises an alert. If that ever gets noisy, replace the `throw` with an IF
node that answers politely instead.

**What was already sending CAPI events, investigated 6 Sep 2026.** The owner
noticed Events Manager still showing Conversions API traffic. It is real but it
is not ours and it is not healthy:

- the event is **`pageView` in lowercase**, which is NOT Meta's standard
  `PageView`. Meta files it as a custom event, so it cannot drive standard
  optimisation and never aggregates with the real `PageView` row;
- it **stopped 3 days before** (the 3 Sep cutover), like everything else;
- it comes from **`meistarklase.marketingaskola.lv`**, a "Meta Reklāmas
  Vebinārs" landing page, not from marketingaskola.lv. The pixel
  3817680101624891 is shared across **four** websites.

That page is a **Lovable app** (`gpt-engineer-file-uploads` assets,
`/~flock.js`) behind Cloudflare, with the pixel hardcoded client-side. The
CAPI sender itself could NOT be identified from outside: `/~flock.js` is only
Lovable's web-vitals bundle, and neither Supabase project has any edge
functions. It is most likely a Lovable or partner integration configured
inside Events Manager. **Find and fix or retire it before switching our relay
on**, or two senders with different naming conventions will write to one
dataset. Event Match Quality on the dataset is currently **6.1/10**, under the
~7 Meta considers workable.

**Stripe → CAPI is written but NOT created in n8n.** The workflow is validated
and preserved in `docs/n8n-stripe-to-meta-capi.md`; the automated creation call
was refused by a permission classifier, so it needs pasting in by hand. It is
the most valuable of the three because it is server to server (immune to
blockers) and carries the real amount, and it uses the Stripe session id as
`event_id` so retries cannot double-count.

**`capiSecret` in site.json is obfuscation, not authentication** — it ships in
client JS and anyone can read it. It stops drive-by noise. The genuinely
tamper-proof events would be server-to-server ones (Stripe purchase,
MailerLite subscribe) posted to the same webhook; those are NOT built yet and
are the obvious next step, because they also carry real revenue values.

**The privacy policy was wrong about the host.** It still named GitHub Pages
as the processor doing the hosting, three days after the 3 Sep 2026 cutover to
SiteGround; corrected, and Meta Platforms Ireland added to the processor list
now that its pixel runs. **The exact SiteGround legal entity is not stated —
confirm it with the owner and add it.**

**CSS and JS are cache-busted, and they have to be.** `.htaccess` asks for
"access plus 1 day" on CSS/JS, but **SiteGround's own cache layer overrides it
and serves them with `max-age=31536000` — a full year.** Without a changing
URL, a returning visitor keeps last year's script: this silently swallowed the
analytics rollout on 6 Sep 2026, and the browser was still running pre-deploy
JS while the server had the new file. `base.njk` now passes every CSS/JS href
through the `bust` filter (`eleventy.config.js`), which appends `?v=<8 hex of
the file's own sha1>`, so the URL changes when and only when the file does.
Verified by editing a file, rebuilding and reverting: the hash moved and came
back. **Any new CSS/JS reference must use `| bust` or it will not reach
returning visitors.**

**Images are stamped too, by a TRANSFORM, not a filter (10 Sep 2026.)**
`.htaccess` asks for "access plus 30 days" on `/img/` and SiteGround overrides
it with `max-age=31536000` there as well, so an image REDRAWN at a path a
visitor has already loaded never reaches them again. Ten blog covers were
replaced that day, the server had the new bytes, `curl` confirmed them - and
`/blogs/` went on showing the previous artwork. Owner: *"you didnt update the
new header images in /blogs and other linked pages."*
The `imgBust` transform in `eleventy.config.js` appends the same `?v=<sha1>`
to every `src="/img/…"` and to the absolute `og:image` / `twitter:image`
URLs. **A transform rather than a filter on purpose** - covers are rendered
from front-matter `image:` in six templates (blog index, categories, homepage
loop, related posts, the post hero fallback, in-article infographics), and a
filter has to be remembered at all six. Three things read these URLs back and
all three already cope: `ASSET_RE` stops at `?`, `cleanPath` strips the query,
and `check-site.mjs` splits it off.
**So a redrawn image needs no other action** - rebuild and the URL changes.

**Analytics + consent. GA4 IS LIVE (6 Sep 2026), loaded DIRECTLY, not via
GTM.** `site.analytics.ga4Id` = `G-5SEQ339399`; `gtmId` stays empty. Setting
EITHER renders the consent card (`.consent`) and `src/js/consent.js`, which
sets Consent Mode v2 defaults to denied, loads nothing until "Piekrītu",
remembers the choice in localStorage and reopens from the footer "Sīkdatņu
iestatījumi" button. Never on `PREVIEW` builds. The gtmId path still works
and both can run together.

**Why direct and not the container** (owner's call, asked and answered):
`GTM-MVJJGQ4` still holds two tags last edited in 2020 — a **dead Universal
Analytics** tag (Google shut UA down in July 2023) and a **Facebook Pixel set
to fire on All Pages**. Publishing that container to turn analytics on would
have switched that pixel back on as a side effect. Nothing in the Google
accounts was changed. If the container is ever cleaned up, set `gtmId` and
clear `ga4Id`.

**How the tracking was lost in the first place, worth knowing:** the GA4 data
stream is named *"MonsterInsights - marketingaskola.lv"* — a WordPress
plugin. It died with the WordPress install at the 3 Sep 2026 cutover, and the
static site carried no tag at all, so GA4 recorded **no data from 3 to 6 Sep**.
Anything in GA4 dated before the cutover is WordPress-era; the page titles in
those reports are the old ones and do not match the current site.

Verified end to end in the browser before shipping: before consent zero
Google requests and all four Consent Mode signals denied; after "Piekrītu"
gtag.js loads, consent updates to granted and a real hit reaches
`region1.google-analytics.com/g/collect?v=2&tid=G-5SEQ339399`; after
"Noraidīt" zero Google requests on reload.

**The consent card could not be closed until 7 Sep 2026.** Owner: *"a cookie
banner that wont close at the button click"*. `consent.js` was doing its job
(`banner.hidden = true`, choice saved, gtag and fbq loaded) but
`.consent { display: grid }` is a class rule and outranks the browser's own
`[hidden] { display: none }`, so the card stayed painted. The stylesheet now
opens with `[hidden] { display: none !important; }`, so the attribute wins over
any display rule. **Toggle visibility with `el.hidden`, never with a class
that sets `display`** - and if you give an element a `display` rule, it will
still hide correctly because of that reset.

**Sitemap `lastmod` comes from git, not the filesystem (7 Sep 2026).**
Eleventy dates a page from its file mtime, and `actions/checkout` rewrites
every mtime to the clone time — so the LIVE sitemap stamped all 21 pages
with the deploy day and all 40 posts with `updated: 2026-09-05`. A lastmod
that moves for every page on every deploy is false, and it is a signal
crawlers learn to ignore, so it was worse than having none. The `lastmod`
filter now resolves, in order: an explicit front-matter `updated:`, then
the date of the last commit that touched the source file (one `git log`
pass, cached for the build), then the file date. **`deploy.yml` sets
`fetch-depth: 0` on both checkouts** — without the history every file maps
to the one fetched commit, so the filter refuses a map with a single
distinct date and warns rather than silently recreating the cluster.

Post `updated:` dates were spread across August–7 September the same day.
Two rules hold and must keep holding: **`updated` is never earlier than
`date`**, and the eight posts published in that window have `updated ==
date`, which is what suppresses the reader-facing "atjaunots" line in
`post.njk` for a post that has not actually been revised.

**GA4 key events are set (8 Sep 2026).** In the property (363934063,
`marketingaskola.lv`) under Data display → Events, three are starred and all
three are live on the stream: **`generate_lead`, `begin_checkout` and
`contact_click`**. Without this Google Ads cannot import them as conversions
and nothing in GA4 says which article produces an enquiry, which is what
should choose the next post.

**`schedule_booking` is NOT starred and cannot be yet** — GA4 only lists
events it has seen in the last 28 days, and nobody has clicked a Cal.com link
since tracking went live on 6 Sep. Star it once it appears; the code already
fires it (`main.js` delegated click handler, any `cal.com` href).

Three legacy key events remain from the MonsterInsights era and all say "No
stream data detected": `close_convert_lead`, `purchase`, `qualify_lead`. They
were left alone deliberately — harmless, and unstarring is the owner's call —
but they do pad the conversions report with rows that will never populate.

**The `Form ID` custom dimension is registered (14 Sep 2026, owner approved).**
Event scope, parameter `form_id`: `forms.js` sends it with every form's
`generate_lead` (the form's `data-form` key: `contact`, `course`, `liaa`) and
`leadmagnet.js` with the popups' (`liaa-sagatave`, `lapas-parbaude`). It is
what splits the one key event by source in reports and explorations. A new
form needs only its own `data-form` key; the dimension does not change.
**Custom dimensions are not retroactive** - leads before 14 Sep 2026 show
`(not set)`. The ten MonsterInsights-era custom dimensions (`affiliate_label`,
`email_address`, `wp_user_id` and the rest) were left in place; nothing sends
them now, and archiving them is the owner's call. `email_address` must never
receive data: Google's terms forbid personal data in Analytics.

**Meta descriptions were rewritten for CTR the same day.** Google bolds query
matches inside the snippet, so eight descriptions that never contained their
own focus phrase were throwing away the cheapest CTR gain available to a page
that already ranks (`/b2b-marketings/` never said "B2B"; `/maksliga-intelekta-riki/`
said "MI rīki" while searchers type "mākslīgā intelekta rīki"). Length was NOT
the problem and was left alone: only four descriptions sitewide are under 120
characters and three of those are correct.

**Headings and link names.** Footer and TOC labels are `<p class="footer-h">` /
`<p class="toc-h">` (they were h4s that skipped levels on every page); post
cards use `.post-title` — h2 on the blog index and category pages, h3 where a
section h2 precedes them. The `cellLinkLabels` transform gives every
"Uzzini vairāk" inside a `.cell` an aria-label ending in the cell's h3. The
nav toggle has `aria-controls`, active links `aria-current`.

**Blog index search.** `/blogs/` has a client-side filter over title,
description and category (diacritics folded, so "marketings" finds
"mārketings"); the count and an empty state update live.

**Services grid.** The seventh cell on `/pakalpojumi/` spans the row
(`.cell--wide`) instead of leaving two empty cells.

**Copy.** Category pages have real descriptions (`categoryList.json`), eight
meta descriptions were trimmed under 160 characters, four titles gained the
brand, the "2025. gadam" e-book copy is evergreen, and five bare "šeit" links
say where they go.

**The two year-stamped permalinks are gone (5 Sep 2026, owner's call).** Their
titles already said 2026 while the URLs still said 2025, and these articles are
rewritten every year, so the year had to leave the URL rather than be bumped:
`/5-digitala-marketinga-tendences-2025-gada/` → `/digitala-marketinga-tendences/`
and `/google-reklama-2025/` → `/google-reklama/`. Both old URLs 301 in
`src/.htaccess`, and all 24 internal references were repointed. The SOURCE
FILENAMES deliberately keep their old slugs (`google-reklama-2025.md`), because
`apply-covers.mjs` derives `cover-<filename>.webp` from them and renaming the
file would orphan the cover image. The permalink is explicit in front matter,
so the filename never reaches a URL.

## Latvian polish through the OpenAI API (5 Sep 2026)

Owner: *"please consider using a later OpenAI model for writing via API;
their Latvian is actually quite good, so let's test it on one article."*

`node tools/lv-polish.mjs <slug> [--model=gpt-5.5] [--write]` sends a post's
body to an OpenAI text model with a Latvian editing brief (fix calques,
English sentence shapes, American marketing jargon and grammar; change no
facts, structure, links, shortcodes or length; "Tu", short sentences, no em
dashes). Without `--write` it writes `<slug>.polished.md` for a diff.

**It is a second pass, not a writer.** What it reliably catches on this
site's drafts: wrong cases (`tikai fakti` -> `tikai faktus`), agreement
(`no lieliem datu apjomiem` -> `no liela datu apjoma un uz tā pamata`),
outright typos (`salieekam`, `nediraini`), and anglicisms the owner has
objected to (it replaces the noun `kreatīvs` with `reklāmas materiāls`
throughout). What it costs: it flattens a couple of idioms per article into
plainer phrasing, so **read the diff before applying**.

Three guards, each added because the model broke something:
- it verifies heading count, the link list and the `{% infographic %}`
  blocks, and **exits 2 without writing** if any changed;
- typographic quotes are normalised back to straight ones (the site uses
  straight quotes everywhere);
- **raw HTML lines are restored verbatim** - it rewrote an en dash inside a
  YouTube embed's `title` attribute.

Model ids on this key are the `gpt-5.x` / `gpt-6-astra` family; `gpt-5.5` is
what these runs used. `gpt-5` is NOT a valid id, despite being the tool's
old default.

**`npm run lv:review` is the companion that only REPORTS** (`tools/lv-review.mjs`;
takes slugs, paths, `--posts` or `--pages`). It exists because lv-polish
rewrites wholesale and therefore never tells you what it *left alone* — over
one session the owner caught three constructions it had passed over
("Esi pārāk tuvu savam biznesam", "ar sveša cilvēka acīm", "svešs skatiens"),
all calques that read fine to a non-native writer. lv-review quotes the
offending sentence, says why, suggests a fix, changes nothing, and **drops any
finding whose quote is not literally in the file** (the model paraphrases and
would otherwise invent). It also reads `src/pages`, which lv-polish cannot —
and the worst of those three offenders was on a page.

**Precision: roughly one finding in three is worth acting on.** Measured, not
guessed — every finding on one article was judged by hand: 5 of 14 were real.
A full run reports ~650 findings over 41 posts, which is not 650 errors; the
model over-flags on long prose. **Use it to find PATTERNS that repeat across
files, not as a to-do list.** Two such patterns were real and were fixed
sitewide: "X puse" (14 instances) and the reflexive "optimizēties/optimizējas
uz" (a system does not optimise *itself* onto a goal). The plain active
"optimizē uz konversijām" is normal industry Latvian and stays.

**It cannot tell voice from error.** On `/video-reklama/` it flagged the improv
performers' own comedic bios — *"esmu improvēzijs gan Latvijā, gan citā vietā
Latvijā"* is a joke, not a mistake. Never apply its findings to quoted people,
testimonials or verbatim client copy. It is reliable on OUR prose only.

**The calque it found most of: "X puse" for the English "the X side (of it)".**
Fourteen instances across the blog — "kampaņas puse", "budžeta puse",
"mājaslapas pusi", "meklētāja pusi", "plānošanas puse" — nearly all in the
same closing formula "bet X puse rakstā Y". All rewritten to natural forms
("bet par budžetu lasi rakstā Y"), which also broke up a template that was
repeating across a dozen articles. **Keep**: `servera puses notikumi` (the
accepted term for server-side events), `juridiskā puse` (genuinely idiomatic),
and `pusi lauku` / `uz pusi` (literally "half").

## The 2026/2027 blog rewrite pass (in progress)

Owner: *"go through each blog article and re-write it for 2026/2027 current
trends... deep linking between the relevant blog posts, and also outbound
links to affiliates or actually good tools where appropriate. Leave those
that are still relevant today without much changes. End posts with good
CTAs."* Length target 900-1,100 Latvian words (Latvian runs ~40% shorter
than English, so that is 1,200-1,400 English words - do not pad to hit a
literal 1,000 floor).

**Link priority, owner's own:** the Meta course and the agency services
first, the general digital marketing course second, other lecturers' courses
only where the topic genuinely belongs to them.

**The Meta cluster shares one editorial line**, so the five posts agree
rather than contradicting each other: the algorithm now picks the audience,
so the work moved to (a) the signal - pixel PLUS Conversions API, (b) three
to five genuinely different creatives per ad set, (c) leaving the campaign
alone long enough to leave the learning phase. Stacked interest audiences and
tight lookalikes are called out as harmful in a market this small; the 10%
lookalike advice for Latvia is the owner's own and stays.

**All 33 posts have been through this pass (5 Sep 2026).** Recent ones
(`marketinga-automatizacija-ar-ko-sakt`, written 21 Aug 2026) were left
alone; the rest were either rewritten or corrected.

**Factual errors found in the existing copy and fixed** - worth listing,
because they were live for years:
- `cik-maksa-reklama-facebook` published a budget formula that MULTIPLIED
  by the conversion rate instead of dividing (100 x 0,50 x 5% = 2,50, not
  the 1000 EUR it claimed). It now works backwards: customers -> clicks ->
  budget.
- `marketinga-macibas` stated a Facebook ad cannot run on any other
  platform. One Meta ad runs across Facebook, Instagram, Reels, Messenger
  and partner sites.
- `seo-optimizacija-tavam-biznesam` credited Google's algorithm with scoring
  transition words and passive voice. Those are Yoast plugin criteria. It
  also taught keyword density (1-2,5%), an obsolete myth.
- `7-digitala-marketinga-riki` recommended Google Optimize, shut down by
  Google in 2023.
- `epasta_marketings` treated open rate as a metric to steer by; it has not
  been reliable since Apple began pre-loading images.
- `tiktok-reklamas-klientu-piesaistisanai` closed by selling the TikTok
  course, retired in Sep 2026.
- `kas-ir-seo` told the reader to see a "Digitālais mārketings" article and
  did not link it; `instagram-reels-marketingam` had no CTA at all.
- Stale third-party statistics were dropped rather than carried forward (a
  Wolfgang Digital 2020 report, 2023/2028 AI market sizes).

**The one editorial line the whole blog now shares**, so posts stop
contradicting each other: execution got cheap (a draft is a prompt away),
algorithms took over audience selection, and some search answers never
reach a website - so value moved from making to choosing. In the ad posts
that means signal (pixel PLUS Conversions API), three to five genuinely
different creatives, and leaving a campaign alone long enough to leave the
learning phase. In the SEO and content posts it means general explainers
lose clicks and what earns the visit is what a model cannot invent.

**Length.** Latvian posts land 580-2,250 words, most 650-1,200. Several
decision-shaped posts are deliberately short; padding them was rejected in
favour of adding sections that were genuinely missing (what it costs in
time and money, what to measure, what the tools actually cost).

**Five new posts written 5 Sep 2026**, chosen by gap analysis rather than
keyword volume: each one was already being linked toward by the rewritten
cluster and had nowhere to land.

| slug | why it exists |
| --- | --- |
| `/konversiju-uzskaite/` | 16 of 33 posts said tracking decides results; none explained it |
| `/google-ads-pirma-kampana/` | the site sells a Google Ads course and had no practical campaign post |
| `/google-uznemuma-profils/` | local search, the channel the trades examples in other posts need |
| `/majaslapa-kas-pardod/` | posts say "fix the destination first" and had nowhere to send readers |
| `/reklamas-video-ar-telefonu/` | posts repeatedly say "film three vertical videos" and never said how |
| `/remarketings/` | mentioned across the ad cluster, never explained; the standard advice is now backwards |
| `/atslegvardu-izpete/` | both SEO posts and the Google Ads post send readers here |
| `/b2b-marketings/` | several posts tell narrow-B2B readers to do something else and had nowhere to send them |

Three more were added the same day (eight in total, 41 posts). Two carry
findings worth keeping:
- **Retargeting has inverted.** The version every guide leads with (pixel,
  follow the site visitor around the web) is now the WEAKEST of the four
  options: third-party cookies are blocked by default in Safari and Firefox,
  iOS opt-in is a minority, and Meta's cookie-based match rate has fallen
  materially. Uploaded first-party lists and in-platform engagement
  audiences (video viewers, message senders) are the strongest, because no
  browser can block them. `/remarketings/` ranks all four accordingly.
- **Keyword tools under-report this market.** A large share of valuable
  Latvian queries show as "0 searches a month" because the volume sits under
  the tool's threshold. Never discard a query the tool cannot see if
  customers actually ask it.

Facts in these were **researched, not recalled** (Meta's one-click CAPI from
spring 2026 and the 1-10 Event Match Quality score; Google retiring
standalone Display into Demand Gen in July 2026 and AI Max absorbing DSA;
Google Business Profile carrying the largest share of local ranking
signals). Re-check them before reusing; this is the fastest-moving material
on the site.

**Owner directions that shaped them (5 Sep 2026):**
- *"tracking also does not really decide the cost, just shows it"* — correct,
  and an overclaim of mine had spread to three posts. The honest line, now
  used everywhere: tracking makes the real cost visible and gives the
  algorithm something to learn from; **decisions** lower the cost.
- *"use smart copywriting and persuasion to move and inform people why
  professional services like mine move the needle"* — each new post closes
  with a section making that case from the article's own logic (tracking
  breaks silently and nobody invoices you for it; you cannot read your own
  page with a stranger's eyes), then three routed options: learn it, get it
  audited, or hand it over. **Persuasion through specificity, never through
  invented numbers** — the only figures used are the owner's own from
  `/sazinies/` and the course pages.

**Every post now has at least two inbound links from other posts.** New
posts arrive as orphans; wire them in deliberately or they stay that way.

**No affiliate links have been invented.** Outbound links point at the
vendors themselves (ChatGPT, Claude, Canva, CapCut, MailerLite, Meta's own
tools). Send real affiliate ids for a one-pass swap.

### The how-to post, and four procurement facts (14 Sep 2026)

`/cenu-aptauja-liaa/` (category `marketinga-strategija`) is the cluster's
search entry: how to run the cenu aptauja itself. Every figure renders from
`liaa.json`, it ends on `liaa-disclaimer.njk` like the three pages, and it is
linked from the pillar's section 04, `reklamas-agenturas` and
`digitala-marketinga-agentura-izaugsmei`. **The popup is off there** (`lmOff`):
the audit variant is off-topic, and the LIAA variant would offer the PDF the
post already links twice.

Researched for it, all from the LIAA programme page, now in CONTENT-RULES.md:

- Quotes must arrive **electronically** - e-mails or electronically signed
  documents. A price given on the phone does not count.
- The survey documents **are attached to the export activity plan** when the
  company applies. Corrected 17 Sep 2026: this line said they were not
  submitted, which is true only of invoices and other cost-proving documents.
- **No transactions with related parties**: the recipient, its members,
  shareholders, council or board members, their relatives to the second
  degree, spouses, representatives.
- Procurement applies to a contract of **70 000 € or more** (MK Nr. 104), so
  "pārsniedz" was wrong at the boundary. The pillar step, its FAQ and the
  sagatave PDF say "vai vairāk" now.

Two sentences came OUT for the same reason. "Kritērijiem jābūt pierakstītiem
iepriekš" (pillar and PDF) is good practice, but LIAA does not publish it as a
rule; "parasti vajag 3" softened a rule that is firm. **State only what the
programme page states, at the strength it states it.** And a general agency
post that links here must say *export* marketing: the programme reimburses
export-marketing activities, not agency work as such.

### Offers reshaped after the rules check (17 Sep 2026)

LIAA's regulation and FAQ were re-read on 17 Sep 2026 (details in
CONTENT-RULES.md), and the owner approved three changes the same day:

- **The materials package is exactly three lines: brochure, banner set,
  video.** LIAA's FAQ supports only "bukletu, baneru un video rullīšu izstrādes
  izmaksas", so the identity adaptation moved inside the brochure and banners
  and the handover files inside every line. Still 15 working days, 4 900 €.
- **Partner search promises three meetings that took place**, the result LIAA
  requires, and keeps working at no extra fee until they happen, not beyond
  31.12.2026. A meeting counts when the company attends. The wording lives in
  `liaa.json` as `promise`: the scope include and the quote PDF render it, and
  the page FAQ says the same in its own words.
- **The deadline facts are on the pages:** the last year to submit and
  carry out a plan (`lastYear`, 2027 since the extension below), LIAA decides within 24 working days
  (`decisionDays`), finished activities cannot be included, and the price
  survey happens before the plan goes in. The sagatave PDF carries the first
  two.
- **Corrected 18 Sep 2026, two things the first version got wrong.** "Last
  year" is conditional on the programme getting no extra funding, and the
  condition now travels with it everywhere. And an activity does NOT have to
  finish by 31 December: LIAA's FAQ lets one that cannot finish in time run to
  the claim deadline, 31 March of the next year (`claimBy`). Both offer pages
  said "visam jānotiek līdz gada beigām", which is stricter than LIAA; they now
  quote the rule. The telemarketing promise still stops at 31.12.2026, which is
  a business choice, not LIAA's rule.
- **Extended into 2027 (LIAA, 9 Oct 2026; site updated 3 Nov 2026).** "Pieejamā
  finansējuma ietvaros" support runs through 2027: applications until
  31.12.2027 or while funding lasts (`applyUntil`), 2027 is now the conditional
  last year (`lastYear`), and a 2027 plan's activities may run to 31.03.2028.
  The budget on the programme page went from 15 400 000 € to 20 434 299 €
  (`budget`). Contracts concluded by 29 Sep 2026 were amended unilaterally to
  extend the period; the pillar FAQ says so. Source:
  <https://liaa.business.gov.lv/aktualitates/eksporta-atbalsts-uznemejiem-sobrid-pieejams-ari-2027-gada-darbibam>.
  **The offer pages no longer name the plan's year** - they say "gadā, par kuru
  plāns tiek iesniegts", because a plan covers the year it is FOR and two years
  are now open at once; rendering `lastYear` there would have told a buyer in
  November 2026 that only 2027 activities count. `claimBy` stays the generic
  "nākamā kalendārā gada 31. martam" for the same reason. **Still open, the
  owner's call:** the telemarketing promise's 31.12.2026 cutoff (`promise` in
  `liaa.json` and the page FAQ) is already past for any programme that starts
  in 2027.

Found alongside: both offer pages said "Termiņu, {{ o.term }}, skaita no …"
while `term` already ends with its own start point, so the live sentence
repeated itself. It reads "Izpildes termiņš ir {{ o.term }}" now.

## Answer engines: what an assistant can read (18 Sep 2026)

Owner: *"is the website AIEO / GEO optimised for llms?"* Measured before
changing anything, and the retrieval half was already fine: `robots.txt`
allows everything, GPTBot, OAI-SearchBot, ClaudeBot, PerplexityBot,
Google-Extended and Bingbot all get a full 200, and the pages are static HTML
so nothing waits on JavaScript. **SiteGround's bot challenge does NOT block
the AI fetchers** - checked by fetching a page through Anthropic's own fetcher
and through a third-party reader, both from datacenter IPs: both got the real
page and answered three questions off it correctly. Re-run that check before
believing any report that the site is invisible to assistants.

What was missing was the markup that makes the answers extractable:

- **FAQPage now comes from the accordion itself.** The `faqSchema` transform
  in `eleventy.config.js` reads the rendered `<details class="faq">` blocks and
  injects a FAQPage node. **Only summaries ending in a question mark** - `.faq`
  is also the course pages' module accordion, and "1. Meta reklāmas pamati" is
  not a question. Pages that already emit FAQPage from front matter and
  `noindex` pages are skipped. 11 pages carry it now, 71 questions; it was 3.
  A new FAQ needs no schema work at all, which is the point of the transform.
- **The article author is a Person, not the company.** One `#rihards` node,
  referenced by `org.founder` and by every BlogPosting, and `post.njk`'s author
  strip names him too, so the byline and the schema agree. The WordPress site
  attributed posts to the same person, so this states what was already true.
  A post can override with `author:` in front matter.
- **Service on the five ordinary service pages** through `service: { name,
  serviceType }` in front matter (the LIAA pages keep `service: { key }`).
  **Prices stay out unless the page prints them** - these are quoted by scope,
  and a schema price the page does not show is a promise nobody made.
  `service: { booking: true }` on the consultation page takes the three prices
  from `booking.json`, the same source the page renders.
- **HowTo on `/cenu-aptauja-liaa/`** through `howto: { name, steps }`. The step
  texts carry NO figures on purpose: the page renders the number of quotes from
  `liaa.json`, and a number typed into front matter would drift.
- **`/llms.txt`** (`src/llms.njk`) is the site in one page: what the company is,
  the facts an assistant may quote, and every page worth reading with a
  one-line description. Every number renders from `courseSessions.json`,
  `booking.json`, `liaa.json` and `site.json`, and the article list is
  generated, so it cannot go stale on its own. One English sentence identifies
  the company for English-language questions; everything else is Latvian.
- **IndexNow** (`npm run indexnow`, `tools/indexnow.mjs`, a deploy step after
  the cache flush) submits the URLs whose sitemap `lastmod` is today, which is
  exactly what a deploy just changed - never the whole site, which is what the
  protocol asks. The key lives in `site.json` as `indexNowKey` and is served at
  `/<key>.txt`; it is public by design. It matters because Bing feeds Copilot
  and part of ChatGPT's search.

**The biggest lever is off-site and is still open.** An assistant answering
"which agency in Latvia does export marketing" repeats what other sites say,
and marketingaskola.lv is in almost no directory. The partner list built the
same day (`liaa-partneri.csv`, in the session scratchpad) names 38 associations,
clusters and consultants, several of which publish member directories.

**Also still open:** the site is Latvian only, so an English-language question
never surfaces it. That is a business decision, not a defect.
