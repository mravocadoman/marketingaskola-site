# Services, prices, courses, offers, portfolio cases, landing pages

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

### Less text: labels, terms, one-sentence leads (9 Oct 2026)

Owner, on a seven-item list of two- and three-line sentences: *"this is just
big blob of text... less text, put only what's important, reorder etc. Also
for other similar sections the same."* Twelve sections across nine pages were
measured as text-heavy and rewritten to one pattern:

- **Leads: one sentence.** The heading already says half of what most leads
  repeated.
- **`.tick-list--labels`:** `<li><strong>Label</strong>One clause.</li>` - the
  bold label on its own line is what a skimming reader takes away.
- **`.terms`:** commercial terms set apart with the open-FAQ cyan bar, so the
  strongest promise is not the second sentence of a lead. On
  `/facebook-reklama/` it carries the no-fee clause in its live wording - still
  load-bearing, see the offers section - plus the three-month period and the
  separate ad budget, worded as the FAQ already words them.
- Text that restated an adjacent figure or heading was cut, never a fact or a
  hedge ("parasti" stays). **LIAA pages only gained labels**; every sentence
  there is verbatim, because CONTENT-RULES.md governs that wording.
- New Latvian went through `lv:review` as an isolated file of just the new
  sentences (a whole-page run reports on text nobody touched): 17 of 24 taken.
  Rejected: the load-bearing terms wording, and the site's own idioms
  ("paredzami piesaistīt", "atved pieteikumus", "pieprasījumi").
- Found alongside: two course pages had an EMPTY left column, left behind when
  the decorative bands were removed on 4 Sep. Both now split their own content
  across the two columns.

## Case-study videos on /video-reklama/ (21 Aug 2026)

`.video-embed` carries the aspect ratio of the **actual file**, via
`--ar` (default `16 / 9`, `.video-embed--vertical` sets `9 / 16`). It used to
hard-code `padding-top: 56.25%` for everything, which letterboxed the social
clips into squat black slabs a fraction of their real height.

`node tools/probe-video.mjs <url…>` reads the true dimensions out of the MP4
`tkhd` box (no ffprobe here). It measured **all eight case-study clips as 9:16**
— 480x854, except Lumi's second at 1080x1920. Re-run it before trusting any
assumption about a video's shape. Note the `tkhd` width/height sit at offset
76 (v0) / 88 (v1) from the body start, after the 36-byte matrix; 84 lands past
the end of a v0 box and returns junk.

The MP4s are `<video controls preload="metadata" playsinline>`, not `<iframe>`.
As iframes the browser wrapped each one in its standalone media viewer, which
is why one cell showed different player chrome from its neighbours.
`preload="metadata"` is deliberate — the eight files are ~44 MB together.

Layout: `.video-row` is its own 4-up grid capped at 860px (2-up under 860px) so
four tall verticals do not tower over the section, and `.case` / `.case-result`
give each study one left edge with the outcome marked by a thin rule.

**Videos are local now (2 Sep 2026).** All nine clips (eight case studies plus
the Instagram-templates demo) were downloaded and transcoded with ffmpeg
(libx264, preset slow, crf 27, faststart, AAC 96k) into `src/video/`:
52 MB of originals became 14.9 MB, no clip over 3 MB, frame sizes kept
(Lumi's 1080x1920 capped to 608x1080). Each has a WebP poster frame next to
it, and the `<video>` tags use `poster` + `preload="none"`, so a page load
fetches nine small posters instead of nine MP4 headers. The Instagram demo is
2.57:1 and sets `--ar: 1218 / 474` inline. `src/video/` ships through the
referenced-assets copy step (see the second-pass section), not a passthrough.

**One open content item, flagged not changed:** the Lumi copy says
"vertikāls Reels un horizontāls Feed" and describes making both formats, but
all four clips are vertical. Either the horizontal Feed cuts were never
uploaded, or they should be added.

## Information architecture (21 Aug 2026)

`npm run content:inventory` dumps every page's title, description, headings and
CTAs plus the post list and category counts — use it before any IA decision
rather than working from memory.

Nav was rebuilt because two real service pages were reachable only from the
footer. Current top level: Sākums · Pakalpojumi · Portfolio · Kursi · Produkti ·
Blogs · Sazinies.
- **Pakalpojumi** now lists all five services including
  `/socialo-mediju-marketings/`, which was a 1000-word page missing from the nav.
- **Kursi** now includes `/tiktok-kursi/`, previously footer-only.
- **Produkti** now includes `/100-instagram-stories-veidnes/`, which had one
  inbound link in the whole site.
- The homepage services grid holds services only; the courses cell was
  redundant because the page already has a dedicated courses section below it.

**`/facebook-kurss-landing/` is deliberately not in the nav.** It has zero
inbound links and duplicates `/facebook-kursi/`, which looks like an orphan but
is the normal shape of a paid-campaign landing page. It was NOT deleted, because
an ad campaign may point at it. It only lacked a meta description, now added.

## AI and automations service (21 Aug 2026)

**Moved 11 Oct 2026 to `/marketinga-automatizacija/`** and refocused on
marketing automation - see "One lead magnet, marketing automation, public
reviews". The old URL 301s.

`/ai-un-automatizacijas/` is a fifth service page following the same structure
as the other service pages. Scope: pieteikumu plūsmas and CRM, e-pastu
automatizācijas, segmentācija, atskaites, AI satura sagatavošana, komandas
apmācība. Entry point is an audit, and pricing follows the existing
"cena pēc darba apjoma" pattern rather than an invented number.

Two posts support it, both categorised `maksligais-intelekets`:
`/marketinga-automatizacija-ar-ko-sakt/` and
`/ai-saturs-bez-zimola-balss-zaudesanas/`. They deliberately sit one level more
practical than the three existing AI posts, which are all "what is AI".

**Owner sign-off still needed** on the service page: it describes an offering
in general terms and makes no claims about results, clients or tools in use.
Confirm the scope is what the agency actually delivers, and add real pricing or
delivery times if they should be public.

**`acquisition.md` was not found anywhere on the machine.** The owner intends
Latvian versions of its content to live here eventually; nothing from it has
been used, because it could not be read.

## IA change — courses simplified, products retired (3 Sep 2026)

Owner: *"I don't want to deal with inquiries about TikTok kursi and Facebook
(video)… ideally we just push the traffic from them towards paid
Konsultācijas. Swap Visi kursi menu under item link to Kursi and just link
the page as main nav page. Also remove Produkti page / nav item for now and
100 veidnes / sociālo mediju rokasgrāmata, as they are all outdated."*

- **Nav is six flat items**: Sākums · Pakalpojumi (the only dropdown) ·
  Portfolio · Kursi · Blogs · Sazinies. `Kursi` links straight to
  `/digitala-marketinga-kursi/`; its dropdown is gone.
- **`/tiktok-kursi/` keeps its page and its SEO** but no longer collects
  intake. Every CTA goes to `/marketinga-konsultacijas/` and the copy says
  the group course is not running and names the consultation prices.
- **`/produkti/`, `/bezmaksas-e-gramata/` and
  `/100-instagram-stories-veidnes/` are `noindex: true`** — out of the nav,
  the footer and the sitemap, but **not deleted and not redirected**. The
  templates page still holds a working Stripe link (6,99 €) and old ads may
  point at it, so the URLs must keep answering 200. Reversible: delete the
  `noindex` line to bring a page back.
- **`/socialo-mediju-marketings/` is taken out as a service (4 Sep 2026).**
  Owner: *"take out sociālo mediju mārketings as service for now to compress
  the offerings; niche down."* Same treatment as the products: `noindex`,
  out of the nav, the footer and the services grid, but the URL still
  answers 200. The grid is six tiles now, which fills two rows of three
  exactly, so `.cell--wide` is no longer used on that page. Three blog
  posts sold the service in body copy and were rewritten to point at
  consultations and the Meta course instead. Reversible: delete the
  `noindex` line and put the nav entry and tile back.
- **`/facebook-kursi/` is retired and 301s to `/meta-reklamas-kurss/`.**
  Owner: *"the video course is old too. See which content is better and keep
  just one, and merge them into one solid LP with online (not recorded)
  course as main product."* The recorded course's marketing copy was much
  the stronger of the two (audience personas, the "svētais Grāls" argument,
  the 36,34 € ROAS example, the instructor bio, B2B invoicing, LIFT, the
  FAQ), so that copy moved onto the live course's page; the **syllabus stays
  the live course's five modules**, because claiming the recorded course's
  nine modules for a three-hour live session would be false. Claims tied to
  the recording did NOT move: 45 lectures, 6,5 h, one-year access, the
  30-day money-back guarantee, the 295→145 price and the Thinkific link.
  The Thinkific product still exists for people who already bought it; the
  site no longer sells it.
- **The paid consultation books itself (4 Sep 2026).**
  `src/_data/booking.json` holds the three formats (60 min / €90, 30 min /
  €60, 5 × 60 min / €370), each with a live Stripe payment link and the
  Cal.com event it lands on. **It is the only place those prices live** — the
  page renders every mention from it. The redirect itself is configured in
  **Stripe** (After payment, "Don't show confirmation page"); `calendarUrl`
  in the data file only tells the templates a calendar exists, so the copy
  can promise an instant booking. Empty it and the copy honestly falls back
  to "we will agree a time"; empty a `url` and the section falls back to the
  enquiry form. The bundle redirects to the 60-minute event and its five
  sessions are booked one at a time from that link — nothing enforces the
  count, so it is tracked by eye.
- **Consultations have their own Cal.com schedule.** The course event uses
  "Working hours", which has NO weekly hours, only date overrides for the
  course dates. Attaching a consultation to it would offer only course days,
  so the two consultation events use a separate schedule, **"Konsultācijas",
  currently a placeholder Mon-Fri 9:00-17:00 Riga that the owner should
  adjust**. Google Calendar conflict checking is on, so genuinely busy hours
  are excluded automatically.
- **Live course groups are data, not prose.** `src/_data/courseSessions.json`
  holds `policy` and, per course, `bookUrl` + `calendarUrl` + the dates.
  **One Stripe payment link covers every date**, because its after-payment
  redirect (set in Stripe under After payment) lands the buyer on the Cal.com
  event, where the months are the real availability and the seat limit is
  enforced. So the page lists the dates as information and shows ONE call to
  action; a button per date could not preselect anything anyway. With no
  `bookUrl` the section falls back to the application form.
- **Cal.com is the booking system** (account `rihards-zeila-pglbwc`; calendar
  events land on rihards.zeila@gmail.com, conflicts checked against the
  marketingaskola.lv Google Calendar). The Meta course event
  `/meta-reklamas-pamati` is 3 h on Google Meet with **Offer seats = 12** and
  **no weekly hours at all**: the schedule "Working hours" carries **date
  overrides**, one per course date (first Tuesday monthly, 10:00-13:00 Riga).
  Adding a month means adding a date override there AND a date in
  courseSessions.json - they are the same schedule and must match.
  Cal.com's own payment app is **Cal Pay, not Stripe**, so payment stays on
  the Stripe side where Stripe Tax already adds the 21% VAT correctly.
- **Permalinks are the WordPress URLs.** Posts live at `/{slug}/` (root level,
  not under /blog/), pages keep their slugs, categories at `/category/{slug}/`.
  Changing any permalink breaks SEO and inbound links at cutover.
- **The EU funding notice and company requisites on `/sazinies/`**
  (SIA "Stonks", Atveseļošanas fonda paragraph) are legally required — never
  remove or reword them.
- **Forms are hand-coded and submit to MailerLite** (see "Forms" above; the
  Tally iframes are gone) and **course purchases go through Thinkific**
  (`marketingaskola.thinkific.com/enroll/...`) plus one Stripe payment link on
  the Instagram-templates page. These are external services — they keep
  working statically; do not replace them with fake forms.
- **The privacy policy at `/privatuma-politika/`** is linked from every form's
  consent checkbox and the footer. It describes what the site actually does
  (MailerLite, Thinkific, Stripe, GitHub Pages, YouTube/Vimeo, consent-gated
  analytics). Keep it in sync when a processor changes; owner/legal review of
  the wording is still pending (2 Sep 2026).
- Site language is Latvian (`lang="lv"`); keep diacritics intact (files are UTF-8).
- Course pricing shown (e.g. 295€ → 145€) is copied verbatim from the live
  WordPress site — it is the owner's real pricing, only he changes it.

## Course pages (rebuilt by hand, 19 Aug 2026)

`meta-reklamas-kurss`, `seo-kursi`, `tiktok-kursi`, `digitala-marketinga-kursi`
use the course-sales layout: in-page `.page-hero` with fact `.chips`,
`.course-layout` (body + sticky `.course-aside` with `.course-card` offer box
and `.instructor-card`), `.tick-list`, `.faq` module accordions, shared
catalog include `src/_includes/course-catalog.njk` (set `catalogExclude`
before including). Facts are owner data — price 150 € + PVN, levels, hours,
instructors (Rihards / Matīss Seipulāns / Madara Dakse). Data decisions made
during the rebuild, revisit with the owner if wrong:
- The stale "Nākamais norises datums: 17. Jūnijs" on the Meta course was
  replaced with evergreen copy ("datumu precizēsim pēc pieteikšanās").
- Meta course hours: page said 3 h, catalog card said 4 h — normalized to
  the course page's 3 h.
- TikTok course keeps its honest "Šobrīd netiek organizēts" badge and has no
  signup form (none existed) — CTAs go to /sazinies/.
- Catalog courses without own pages (padziļinātais Meta/SEO, stratēģija
  vadītājiem) link to the hub form, not to themselves.

## Third course, LIFT retired, fine print shrunk (4 Sep 2026)

**`/google-ads-kurss/` is a full course page**, built on the Meta page's
structure (hero → par kursu → kam paredzēts → 5 moduļi + sticky aside →
rezultāti → pieteikšanās → pasniedzējs → rēķins → BUJ → katalogs → cta-band).
It is wired into the nav dropdown, the footer, `course-catalog.njk` (now
`hgrid--3`), the course form's dropdown and `courseSessions.json`.

- **Instructor is Kristaps Apeināns**, the agency's Google reklāmas
  speciālists per `/sazinies/`. The "vairāk nekā 10 miljonus eiro" figure is
  the site's own claim, lifted verbatim from `/google-reklama-2025/` — it was
  not invented here.
- **Price 150 € + PVN and 3 stundas confirmed by the owner (5 Sep 2026).**
  They started as assumptions copied from the Meta course; they are now the
  real figures and can be quoted.
- Its `courseSessions.json` entry is empty, so **it falls back to the
  application form** exactly like SEO. To sell seats it needs the same three
  things as Meta: agreed monthly dates, a Cal.com event with seats and date
  overrides, and a Stripe payment link redirecting to that event.

**LIFT is gone — the programme ended (owner, 4 Sep 2026).** Removed: the LIFT
section on the Meta course page (eyebrows renumbered 09→08, 10→09), the clause
in Rihards's instructor bio, the present-tense LIFT sentence in his bio on
`/sazinies/`, the CTA in `kas-ir-seo.md`, and the SEO page's "Pieejams 100%
līdzfinansējums" badge plus the same claim in its meta description — the
co-financing WAS the LIFT programme, so it stopped being true too.
**One reference survives on purpose:** the "LIFT vebinārs" case study on
`/portfolio/` is a record of work actually delivered, not an offer. Delete it
only if the owner asks.

**Fine print under a payment block is small and collapsible.** `.fine` had no
bare CSS rule, so the standalone ones in `course-sessions.njk` and
`booking.njk` inherited body size at full container width and read as a wall
of terms (owner: *"this is too big on course pages"*). There is now a `.fine`
rule (14px, muted, 68ch) and a `.fine-more` disclosure that holds the group
minimum, the cancellation window and the invoice line. **The terms were
shortened in presentation, not removed** — they are consumer terms and the
refund promise must stay reachable.

## Three courses, three non-clashing slots (4 Sep 2026)

Owner set the pattern: Google Ads "anytime after 20. Sept, 14:00, monthly";
SEO the same but not clashing with Meta or Google and later in the day.

| Course | Day | Time | Cal.com event | Schedule |
| --- | --- | --- | --- | --- |
| Meta reklāmas kurss | 1st Tuesday | 10:00-13:00 | `/meta-reklamas-pamati` (6262225) | Working hours |
| Google Ads kurss | 4th Tuesday | 14:00-17:00 | `/google-ads-kurss` (6949203) | Google Ads kurss (2325540) |
| SEO kurss | 2nd Thursday | 16:00-20:00 | `/seo-kurss` (6949227) | SEO kurss (2325556) |

Nothing collides on a date, and nothing collides in time even if a date ever
does. **December's Google date is the THIRD Tuesday (15 Dec), not the fourth**
— the fourth is Christmas week. Each course has **its own schedule with no
weekly hours at all**, only date overrides; the dates in
`src/_data/courseSessions.json` mirror those overrides and the two must be
kept in sync by hand. Both new events were **duplicated from the Meta event**,
which is why they carry Offer seats = 12 and Google Meet without being
configured again.

**Cal.com automation notes, learned the hard way:** if the page reports
`innerWidth: 0` and `document.hidden: true`, the tab is a BACKGROUND tab —
Chromium never lays it out, so clicks register but React never opens the dialog
and screenshots fail with "0 width". It is not a minimised window and resizing
does not fix it. Bring the tab to the front first; on this machine the browser
is **Brave, not Chrome**, so:

```
osascript -e 'tell application "Brave Browser"
  repeat with w in windows
    set i to 0
    repeat with t in tabs of w
      set i to i + 1
      if URL of t contains "<some-url-fragment>" then
        set active tab index of w to i
        set index of w to 1
        activate
      end if
    end repeat
  end repeat
end tell'
```

Reading Cal.com's tRPC API from the page works for inspection
(`/api/trpc/availability/schedule.get?input=…`), but **writing through it is
blocked by the permission classifier** — drive the UI instead.

**More automation notes:** coordinate clicks land on
the wrong row in this browser — always act on a `ref` from `find`. For the
schedule `<select>`, open it and then TYPE the schedule name (or arrow down)
and press Enter; clicking an option by ref or coordinate silently picks its
neighbour. The date-override dialog keeps selections ACROSS months, so all
four dates go in one override with one time range and one Save.

**All three courses now sell seats.** Each has a `bookUrl` in
`courseSessions.json` pointing at a Stripe payment link whose after-payment
redirect lands on the Cal.com event above.

**Resolved 5 Sep 2026: the Meta course does cover tracking, "a bit"**
(owner). Module 1 gained one line — *"Pikselis un konversiju mērīšanas
pamati"* — placed there because that module already covers Business Manager
setup. Deliberately ONE bullet, not a module: the owner said a bit, so the
page says a bit. The blog CTAs now say "konta uzbūve un konversiju
mērīšanas pamati" rather than promising a full walkthrough, and
`/konversiju-uzskaite/` points at the **Google Ads** course for the deeper
treatment, because that one genuinely has a whole module for it (module 5).
The SEO course covers analytics in module 4.

## Offers pass (7 Sep 2026) — prices are data, the ladder has one name per rung

Owner: *"how can we further improve the whole website from offers
standpoint"*, then *"continue on the old offers plan"*. The audit (33 agents,
adversarially verified) found a complete ladder — free 20-min call → 150 €
course → 60/90 € consultation → 370 € bundle → managed ads → automation audit
— that no page showed, with prices typed by hand in five places and the
rungs mislabelled at the joins. The owner-independent items were built; the
owner-gated ones are listed at the end of this section and must not be
guessed at.

**`src/_data/courseSessions.json` is now the ONLY source for a course's
`price`, `hours`, `name`, `instructor`, `cadence` and `proof`.** The hero
chips, the `.course-card`, the Stripe button in `course-sessions.njk`, the
catalog tiles and the JSON-LD `Course` (matched by slug in `schemaGraph`, so
the schema can never disagree with the button) all read it; the
front-matter `course:` blocks no longer carry `price`/`hours`. `booking.json`
does the same for the consultation (`best2` is the 60-minute option's
second fit line, `sessions: 5` drives the bundle's per-session price).
**Never type a price into copy again** — in `src/pages/*.html` use
`{{ courseSessions.courses["meta-reklamas-kurss"].price }}`; in posts use
the `{% offer %}` shortcode. Front-matter `description:` strings are YAML
and cannot render Nunjucks, so the few price mentions there are the
remaining hand-typed ones: grep `+ PVN` in `src/pages` after any change.

- **`gross` filter** (`eleventy.config.js`): `150 | gross` → `181,50`,
  Latvian comma. The consumer-facing total is printed ONCE beside the net
  where a private person buys (course button fine print, each consultation
  cell) — muted text, not cyan. Consumer price rules want the final price
  visible; one parenthetical is not the wall of terms the owner objected to.
- **`{% offer "key" [, "field"] %}`** — keys are the three course slugs or
  the consultation ids `60` / `30` / `bundle5`; fields `price` (default,
  "150 € + PVN"), `gross`, `hours` ("3 stundas"), `cadence` ("pirmajā
  otrdienā katru mēnesi"). An unknown key THROWS at build time rather than
  printing an empty string into a sentence. `lv-polish.mjs` treats it as
  load-bearing like `{% infographic %}` and refuses to write if the model
  altered it. It is applied by hand in each post's closing section with
  varied phrasing — one stamped clause across 41 posts would recreate the
  "bet X puse rakstā Y" template that lv-review just dismantled.
- **Past course dates hide themselves.** Session cells carry `data-date`
  and `main.js` sets `hidden` on any date before today (the Meta page was
  selling 8 Sep like December on 6 Sep). Cal.com remains the real
  availability; this only stops the page contradicting it. If every listed
  date is past, the grid is empty — add dates. The optional daily rebuild
  cron in `deploy.yml` was NOT added.
- **Course checkout copy.** The refund promise ("Bezmaksas atteikšanās līdz
  7 dienām pirms norises…") is a visible line under the button, not only
  inside the collapsed disclosure — it is the strongest risk reversal on the
  site. The invoice route is a prefilled `mailto:` (subject + body listing
  what to send) ending "Pēc rēķina apmaksas nosūtām kalendāra saiti", so an
  invoice buyer has a path to the calendar. "Apskatīt kalendāru" stays: the
  URL is the Stripe redirect target, removing the button closes nothing —
  the free-seat hole is closed on the Cal.com side (owner action, below).
- **`proof` per course renders under the buy button only when non-empty.**
  `course-sessions.njk` is one include for three instructors, so a literal
  proof line there would render under the wrong name. Meta carries the
  certifications line; SEO and Google Ads are empty until there is
  something true to say.


**What the pass changed on the pages (all rendered from data, nothing
typed):** "Pieteikties iepazīšanās zvanam" on `/` and `/portfolio/`;
`/pakalpojumi/` closes on two doors (free call, cyan; paid consultation,
ghost, with the prices); the `/sazinies/` card says the paid formats and
"Šī nav iepazīšanās saruna"; the four portfolio cases carry ids
(`#brew-company`, `#cetras-zoles`, `#instant-change`, `#excel-know-how`)
and the hero chips plus a "Skatīt rezultātus" line under each marquee link
to them; `/facebook-reklama/` proves at the buyer's budget (Četras Zoles as
one dated outcome in a `.stats--row`, NOT a second `.panel`), prices the
60-min consultation, describes "Kas notiek pēc zvana" with "parasti" and no
numbers, and promises ONE report (CAC/ROAS-first, conditional on tracking)
in all four places; course pages say "Rezervēt vietu" only while a
`bookUrl` exists, carry "Rīgas laiks" and the language once in the price
card, and the Meta page answers the budget and the two-courses questions
the Google page already did; `/tiktok-kursi/` no longer shows a course
price; the hub is a flat "150 € + PVN par kursu" with the catalog tiles
rendering price, instructor and cadence from data; the consultation page
names the two fixed lengths plus the bundle everywhere (no "30-60 min"),
promises a list "ko pats pierakstīsi", and its instructor card carries the
Meta badges and the lecturing sentence verbatim from `/sazinies/`; 38 blog
closers quote a price through `{% offer %}`.

**The ladder is published (7 Sep 2026).** `src/_includes/ladder.njk` is the
three rungs in one place — Dari pats (course, price and hours from
`courseSessions.json`) → the hub; Izlem kopā ar mums (consultation, price
from `booking.json`) → `/marketinga-konsultacijas/`; Nodod mums (managed
Meta ads for ad budgets from 1 000 €/mēn, video and automation priced by
scope) →
`/sazinies/`. It closes `/pakalpojumi/` in place of the old cta-band and
sits above the application form on the course hub. **Exactly ONE
`.arrow-link` per cell, as a direct child**, so `.cell:has(> .arrow-link)`
makes each card clickable and still points at one URL; the block carries
no button and therefore no cyan, so it is safe on a page that already has
a primary CTA.

**The Meta ad-spend floor is 1 000 € a month (owner, 11 Sep 2026):** *"for meta
ads, we do 1000eur adspend month minimum; otherwise they probably dont have
budget, and we dont want to deal with low budget customers."* It was 500 €.
It is the CLIENT'S AD BUDGET, paid to Meta - not our fee, which stays "atkarīga
no darba apjoma". **One source: `site.metaMinAdSpend` in `site.json`** (a
display string with no-break spaces, `1 000 €`), rendered by the ladder's
third rung and by the `/facebook-reklama/` hero and budget FAQ. The one
hand-typed copy is that page's meta `description:` - YAML cannot render
Nunjucks - so change it there too. The FAQ does not just refuse: below the
floor it routes the reader to the Meta course or a paid consultation, which
is the ladder working as intended rather than a lost lead. The public reason
given is the true one - a small budget gives the algorithm too little data
and the management fee eats the return - never "we don't want you".

**Meta ad management terms are public (owner, 7 Sep 2026):** *"meta ads is
recurring with 3 months commitment; they dont pay if we dont provide
results (they still pay adspend)"*. `/facebook-reklama/` now states it in
two places — the section 02 lead and two FAQs: the service is monthly with
a **three-month initial period**, and **if the result agreed BEFORE the
start is not reached, the management fee is not paid**; the ad budget is a
separate expense Meta charges straight from the client's own account and
is owed either way. The price itself stays "atkarīga no darba apjoma".
**The phrase "par kuru vienojāmies pirms sākuma" is load-bearing** — it is
what makes the promise enforceable in one direction only, so do not
shorten it to a bare "ja nav rezultātu, nemaksā". **What counts as the
result, and who decides it, is still undefined** — agree it in writing per
client at the proposal stage, or the clause is a dispute waiting to
happen. The team-discount promise was removed the same day: nothing
anywhere now says "atlaides kolektīviem" (no percentage or threshold
existed), only "komandām sagatavojam atsevišķu piedāvājumu".

**Owner-gated — NOT done, do not guess (plan §4, 6 Sep 2026):**
1. ~~Confirm 500 €/mēn~~ — RESOLVED 11 Sep 2026: the floor is 1 000 €/mēn of
   ad spend, see above. Owner, 12 Sep: the Meta posts should carry it too, so
   **nine now do** - every post whose closing section offers to run the ads
   (`5-visizplatitakas-...`, `cik-maksa-reklama-facebook`,
   `facebook-reklamas-izstrade`, `instagram-reklama`, `konversiju-uzskaite`,
   `meta-reklamas`, `vai-manam-biznesam-...`, `socialie-tikli`,
   `remarketings`). Each states it in its OWN words, because one stamped
   clause across nine closers is the template this file warns about twice.
   `kas-ir-seo` is the tenth post linking the service and was left alone: it
   names Meta as a channel, it does not offer to run it. In posts the floor
   comes from **`{% offer "meta-floor" %}`**, which reads the same
   `site.metaMinAdSpend` - so it is inside the shortcode guard lv-polish
   already protects, where a bare `{{ }}` would not be.
2. Team pricing: a discount and threshold, or delete "Atlaides kolektīviem"
   (hub, meta description, catalog tile). Closed corporate sessions yes/no.
3. ~~Brew Company: 75 000 € per month or the total?~~ RESOLVED 14 Sep 2026:
   **75 000 € is the TOTAL ad spend over the project, not monthly** (owner).
   `/portfolio/` and `/facebook-reklama/` say so now, and the numbers add up:
   75 000 × 13,36 ≈ the 1M+ revenue. The owner asked not to keep raising it -
   treat it as settled.
   Year of each portfolio case is also still missing. Excel Know How was
   1174 € in the stat and 1175 € in the prose; the stat was aligned to the
   prose (the older, original WordPress text) on 7 Sep — reverse it if the
   stat was right. The Lumi horizontal Feed cuts are claimed in the prose
   as delivered but were never uploaded, so only the section heading was
   changed to stop promising a format the gallery does not contain.
4. Do Meta and SEO participants get materials and a checklist (only the
   Google page claims it)? Attendance confirmation? The hub's "Q&A sesijas
   un diskusiju grupas" claim was DELETED on 7 Sep — nobody runs them; the
   blurb now routes to the paid consultation instead.
5. Group-failure conversion rule and who delivers post-course sessions for
   the Google and SEO courses (the "Pēc nodarbības" block, §3 D, not built).
6. Consultation: cancellation window checked against the 14-day withdrawal
   right; written recap yes/no (page now promises none); Google Meet +
   Latvian chip; bundle expiry/transferability; Cal.com booking questions
   ("Mājaslapa", "Kas šobrīd nestrādā?") — step 02 copy waits for them.
7. Meta service: fee model, setup fee, term, notice, proposal turnaround,
   time to launch, report day (§3 F). Nothing with placeholders goes live.
8. More Timber quote on `/facebook-reklama/` only if it was a Meta lead-gen
   engagement. Četras Zoles IS now named on the Meta course page (the
   portfolio already publishes it) — veto if unwanted.
9. Kristaps: LinkedIn, certification, basis for "vairāk nekā 10 miljonus
   eiro". Matīss: a nameable client behind "2–10 reizes".
10. Account actions: Stripe adjustable quantity (1–12) on the three course
    links; Cal.com — booking questions, minimum notice 3 days, course and
    consultation events hidden from the public profile (the public calendar
    link books a seat WITHOUT paying — that hole is closed on the Cal.com
    side, not by removing the button); whether the Cal.com plan has
    Workflows; the webinar thank-you page's redirect target (its button
    still goes to the blog).
11. Who delivers a TikTok consultation — until then the button says
    "Individuāla konsultācija".

**Nunjucks trap hit three times in one pass:** `selectattr("id", "equalto",
"60")` silently ignores the test and returns every item with a truthy `id`,
so `| first` is always the first option. Look up by index, loop with an
`{% if %}`, or use `rejectattr("sessions")`; on pages the `{% offer "60" %}`
shortcode is the simplest.

## Portfolio cases share one shape (14 Sep 2026)

Owner, on Starfleet Portraits: *"make it the same style as others; currently
there's far too much text."* It had grown to about five times the other cases:
two text rows, a findings panel, two more titled rows, two stat rows and a long
method note. Every case now has one shape: eyebrow, `h2` and a one-sentence lead;
one short paragraph per column; one three-number stats block; and a cover image
plus a results screenshot. The cut kept the facts that carry the case - 19 411 $
revenue, 417 orders, ROAS 3,21, one campaign with the variety in the creative,
the image beating the copy 2,7 times, the canvas default lifting the average
order 32%, 34 automated jobs. Git has the long version.

- **Starfleet Portraits has no images yet** - nothing in `src/img` or the
  archive. It needs a cover and a Meta results screenshot to match the other
  four; until then its stats run as one `.stats--row`.
- **Revenue is not "nopelnīja".** 19 411 $ is Shopify revenue, so the copy says
  "guva … ieņēmumus"; "nopelnīja" reads as profit.
- **Its Latvian went through lv:review on its own** (a temp file at the repo
  root, deleted after - the tool joins every path onto the root). Eleven
  findings, nearly all taken. One mattered beyond style: the old panel title
  said the image "decided 2,7 times more than the text", but the source numbers
  are 2,7x when only the image changed against 1,25x when only the text did.
  The copy now states both. Precision on a results page is part of the claim.
- **No spend figure in its stats**, even though the other cases show
  "investīcijas reklāmā": the source gives revenue and ROAS, not spend, and a
  number is never derived by arithmetic on this site.
- The jump chips at the top of the page include `#starfleet-portraits` now.
- **The other four cases' Latvian was tidied the same day** (owner: *"yes tidy
  the other cases too"*): calques, "kreatīvi", "eur", "vairāk kā" and the em
  dashes, with no number changed. The Brew Company 75 000 € was then
  confirmed as the **total** ad spend and the copy corrected.

## /video-reklama/: AI video or actors with Impromotion (11 Oct 2026)

Owner: *"add the same videos as in homepage at the top. Then, remove the actors
list; and basically make the service that we both offer AI-generated videos,
and have a partnership with Impromotion... Promote actors as premium version and
AI-generated as the cheap alternative."*

- **The header is the homepage reel**, through the same includes:
  `hero-reel.njk` with `reelPlain` (no result cards: they are Meta ad results
  and beside a video they would read as video results) and `reelHref` pointing
  at the page's own `#video`, plus `hero-reel-wide.njk` under the `h1` on
  phones, where `.page-hero .hero-reel` is hidden. main.js needed no change.
  The `/pakalpojumi/` and homepage tiles still show `motifs/video.njk`: a
  second playing video in a tile grid is not worth its weight, so this is the
  one service whose tile is not its header.
- **Section 02 "Divi veidi"** sets the two options side by side: **AI video**
  ("Ātrāk un lētāk": no filming day, actors or crew, more variants for tests)
  and **Video ar aktieriem** ("Premium": actors from Impromotion, filming and
  editing by us). It closes on the ladder between them: test ideas cheaply
  with AI, then film the one that proved itself with actors. No prices,
  because none exist: "lētāk" is relative and the FAQ says why.
- **Impromotion is an improv ACTORS collective** (impromotion.lv, the owner's
  own site, which sells actors for events), not a video studio. So the copy
  says they supply the actors and the script, filming and editing stay ours,
  which is also what the Fitosauna testimonial on the page describes. The link
  sits inline in a card with no `.arrow-link` (a stretched link would cover
  it) and in the FAQ "Kas ir Impromotion?".
- **The actors section is gone**, and with it the five profiles. The photos
  stay in `src/img/2023/11/`, unreferenced, so they no longer ship. The 9 Sep
  section below is history.
- **No AI video example is on the page yet.** The works section is the four
  actor-led campaigns. Add one when there is a real AI video to show; do not
  generate a sample just to fill the slot.
- The homepage tile, the hub's sub and tile and `llms.txt` describe both
  options. New Latvian went through `lv:review` (18 findings, most taken; the
  infinitive button "Salīdzināt abus veidus" kept, as every button here is).

## LIAA export-grant cluster (12 Sep 2026)

Three pages selling into the **MVU eksporta atbalsta darbību plāns**, which
reimburses 60% of eligible export-marketing cost up to 40 000 € a year:
`/liaa-eksporta-atbalsts/` (pillar) plus two fixed-price products,
`/eksporta-marketinga-materiali/` (4 900 € bez PVN) and
`/eksporta-telemarketings/` (7 900 € bez PVN). Owner confirmed both prices and
told me to publish the scope rows as drafted.

**`CONTENT-RULES.md` at the repo root governs every word of it, and it is
compliance, not style.** Read it before editing these pages or writing an ad
for them. The short version: we are a supplier and never an approved or
accredited one (no such status exists in this programme); never guarantee the
grant; prices always ex-VAT because the support is computed on net cost;
printing and production are outside the eligible scope and we say so plainly;
the client runs their own cenu aptauja; every page carries
`liaa-disclaimer.njk` verbatim; and no LIAA/ERAF/EU emblem anywhere. Plus: no
em dashes in this Latvian copy.

**`src/_data/liaa.json` is the one source for every figure** - the programme
facts, both offers, their scope rows, delivery terms and required inputs. The
price box (`liaa-price.njk`), the scope table (`liaa-scope.njk`), the page
copy, the JSON-LD and the quote PDF all read it, so they cannot disagree. The
`eur` filter formats an integer with no-break thousands.

**The price box is a receipt (18 Sep 2026).** Owner: make it clear what the
buyer pays, gets back and is left with. It reads as a sum (price bez PVN,
minus LIAA's share "ja LIAA pieteikumu apstiprina", the client's share under a
double rule, the only large numeral), then a 60/40 bar and three payment steps
(pay the invoice, claim by `claimBy`, LIAA pays up to the support). The invoice
is written "price + PVN" and never as a computed gross number (rule 3), and the
support is never called a discount: LIAA pays it after the claim, we do not
give it. On the pillar the two receipts sit in `.offer-cols`, a subgrid that
keeps them level although the offer leads differ in length.

**A known conflict, deliberately not repeated on the site:** LIAA's older SKV
page still states a 60 000 € annual cap. That is the previous programme; this
one caps at 40 000 €. Expect clients to quote the old number.

**Schema comes from front matter.** `service: { key }` looks the offer up in
liaa.json and emits a `Service` with `offers.price` / `valueAddedTaxIncluded:
false`; `faq: [{q, a}]` emits a `FAQPage` **and renders the visible accordion
from the same array**, so a question can never be in the markup and not on the
page. Both need `service`, `faq` and `liaa` inside the `sd` object in
`base.njk` - that object is an explicit whitelist, and a new schema input that
is not listed there silently produces nothing.

### The quote PDF

`npm run quote -- --offer=materiali --client="SIA X" --regnr=... --contact=...`
renders `templates/cenu-piedavajums.html` and prints an A4 PDF through the
puppeteer/Chrome that the other tools already use (`--html` writes the filled
HTML instead). White paper, not the dark ledger, because it is printed and
read beside two competitors' quotes.

**The line prices follow each row's working days** (owner, 17 Sep 2026). The
term column is parsed: "8 darba dienas" counts 8, a week 5, "4. līdz 7. nedēļa"
20, and the tool exits if a term cannot be read. The last line takes the
rounding, so the column adds up to the fixed total exactly - a quote whose column
does not sum is the first thing a procurement reviewer notices. The tool also refuses to write
if any template slot is left unfilled.

### Two lead magnets, one engine (12 Sep 2026)

**SUPERSEDED 11 Oct 2026: one offer, the automation quiz** (see "One lead
magnet, marketing automation, public reviews"). The sagatave PDF stays, linked
from the LIAA pages.

Owner: *"can we replace the current lead magnet / popup with something related
to these new offers?"* Replaced where it earns its place, kept where it still
fits, because the two audiences are not the same people.

| Where | Offer |
| --- | --- |
| `/`, `/pakalpojumi/`, the four service pages, `/portfolio/` | the LIAA sagatave |
| everywhere else (blog, course pages, categories) | the automated page check |
| `/sazinies/`, `/privatuma-politika/`, `/marketinga-konsultacijas/` and the three LIAA pages | nothing |

**Why split rather than swap.** Blog traffic is small local businesses doing
it themselves, and an export grant is irrelevant to them; the commercial pages
are where a buyer with a budget is reading. **Only ever one popup per
visitor** either way - two overlays is how people leave. `base.njk` picks the
variant from two lists and passes `data-variant`; `leadmagnet.js` shares the
timing, the dismissal memory and the focus trap (the tuned part) and branches
only on submit and result. The three LIAA pages are suppressed because the
real form sits a few centimetres below.

**The offer is a document, never an eligibility opinion.** `npm run sagatave`
(`tools/liaa-sagatave.mjs`) renders `templates/eksporta-atbalsts-sagatave.html`
to `src/faili/eksporta-atbalsts-sagatave.pdf`: page one is the programme's
published conditions, page two a blank cenu aptaujas protokols the recipient
fills in themselves. **Do not turn this into a "do you qualify?" checker** -
CONTENT-RULES.md rule 2 forbids judging that, and LIAA publishes its own
self-assessment calculator. Every figure is filled from `liaa.json`, so
**re-run `npm run sagatave` after any change to that file**: the PDF is
committed and nothing else notices when it goes stale.

- **The file is handed over on screen AND e-mailed.** MailerLite double opt-in
  would otherwise leave someone who gave a valid address with nothing at all.
- **`/faili/` had to be added to `ASSET_RE`** in `eleventy.config.js` - the
  build ships only referenced assets, and a PDF under a new prefix is invisible
  to a scan that only knows `img|video|fonts`.
- **The same webhook takes both**, distinguished by `form`: `liaa` is a quote
  request from the pages' form, `liaa-sagatave` a download. The Code node picks
  the subject and the reply, because promising a price quote to someone who
  only downloaded a template is a promise they never asked for. **Every reply
  body stays a fixed literal** - the webhook is public, and a template that
  echoed user input would make it a relay for attacker-written text.
- `msTrack` fires `generate_lead` with `form_id: liaa-sagatave`, so GA4 can
  tell the two magnets apart on the one key event.

Verified in the browser on both variants: desktop exit intent and the phone's
55% scroll gate both open it, the sagatave posts to MailerLite plus the
webhook and renders a working download link, the page check still posts only
the URL to `/audits` with no e-mail, and at 375px the sheet is 688px of an
812px viewport with the CTA in view. **Pin `scroll-behavior: auto` before
scripting a scroll** - `html { scroll-behavior: smooth }` makes `scrollTo`
asynchronous, and the first phone run reported the popup broken when the page
had simply not moved yet. Same trap as the forms test.

## Persuasion pass, real visuals, the website service (10 Oct 2026)

Owner: *"run some sort of persuasion / copywriting skill... to make the person
continue reading the texts instead of just stating facts and to lead them to a
decision"*, then *"add some visuals for pakalpojumi pages; i.e. actual ads
examples; screenshots; UI screenshots"*, then *"remember to use natural latvian
language, and not translation"*. Working files (offer brief, voice-of-customer
brief, scored reports for `/` and `/facebook-reklama/`) live outside the repo in
`~/Documents/Power Up/write-a-sales-page - marketingaskola/resources/`.

- **Every service page now opens on the reader's problem, and the Meta no-fee
  condition sits in the `/facebook-reklama/` hero**, not only in the terms box.
  The homepage gained a three-card problem section ("Nauda aiziet, klienti
  neatnāk") whose cards each link to their own rung. Its process steps are
  reused on `/pakalpojumi/`. Unverified "visbiežāk / parasti" claims about what
  enquirers say were removed: no data backs them.
- **Proof is shown, not described.** `/facebook-reklama/` carries the four
  real Ads Manager screenshots the portfolio already published (Brew Company,
  Četras Zoles, Instant Change, Excel Know How) as `.img--shot` with a one-line
  `figcaption`. Numbers in captions are read off the screenshot or quoted from
  the portfolio, never computed. Screenshots render at natural size (no
  upscaling). The portfolio's Excel Know How screenshot was mislabelled
  "Mārketinga Skola" in its alt; fixed.
- **`/ai-un-automatizacijas/` section 03 shows our own automation**: the five
  steps of the leads workflow and the real report e-mail for example.com from
  the 25 Sep end-to-end test, drawn as page markup on a dark card (`.flow`,
  `.mail`). The wording comes from n8n's `Salikt atskaiti` and the audits
  workflow; if either changes, change the mock. Its first proof line cites the
  Starfleet result (417 orders, 34 automated workflows, one person checking).
- **New service: `/majaslapu-izstrade/`, websites and landing pages as ONE
  offer** (owner's ask). Hero artwork `hero-majaslapas` built as a pieces motif
  like the other headers; tile 03 on `/pakalpojumi/` (eight tiles now, LIAA no
  longer `.cell--wide`, the grid filler takes the ninth slot), nav, footer,
  `llms.txt`, the LIAA-popup page list and the ladder's third rung all know it.
  **Owner sign-off needed:** the page states no price, timeline or platform on
  purpose; confirm scope, whether existing sites are reworked, and add a real
  client example when there is one. Its example section is this site's own
  rebuild, citing only facts recorded in this file, with a real capture of the
  homepage (`src/img/2026/10/majaslapa-sakums.webp`; re-take it if the hero
  changes).
- **Section 03 "Darbi" lists five sites we built** (owner, the same day):
  starfleetportraits.com (the wide lead card), fitosauna.com, Zaigas darbnīca
  (fitosauna.github.io/zaigas-darbnica/), dzirkaliz.lv and impromotion.lv. Each
  card is a `.cell--media` with a first-screen screenshot at 1440x900
  (`src/img/2026/10/web-*.webp`, consent banners declined, never accepted) and
  ONE link, to the live site. Re-take a screenshot when a site is redesigned.
  Descriptions say only what the screenshot shows, plus two facts recorded
  elsewhere: Starfleet's 417 orders and that Fitosauna is also a video client.
- **Every text card carries an icon (11 Oct 2026).** Owner: *"all of these in
  all the pages need some sort of icons or images to make it more interesting
  and easier to read.. instead of just boxed sections."* 59 text-only `.cell`s
  on live pages got `<span class="card-icon">{% icon "name" %}</span>` above
  their `h3`. Icons are **Material Symbols, Sharp, filled** (square corners,
  solid shapes, like the rest of the site), vendored one file each in
  `src/_includes/icons/` with the Apache-2.0 licence and a README; the `icon`
  shortcode inlines them and a missing name fails the build. A plain grey
  icon, never cyan (the cyan budget forbids mass icon tint), and **no tile behind
  it**: the first version sat on an inset tile, and on a band that made four
  tones in one card. Owner: *"to much of a mix in these sections, and it doesnt
  read as professional."* The same day cards inside a band were given the
  band's own surface (`--cell` / `--cell-hover`), and when that still did not
  please, **card grids were taken off the band altogether** (the fourth band
  rule under "Sections had to separate"). The `--cell` tokens stay as the
  fallback for a hand-written `.sec--band` that ever holds cards. **A new text card
  gets an icon too** - pick one that names the card's subject, not a generic
  check mark. The two retired noindex pages were left without.
- **A picture beside a list must not leave half the row empty (11 Oct 2026).**
  Owner, on `/facebook-reklama/` "Ko Tu saņem": *"why not move part of the text
  below the image in the empty space?"* Measured every picture-and-text row by
  where each column's content ends (the columns themselves stretch to equal
  height, so measuring them shows nothing): three were over 1.8:1 and were
  rebalanced by moving whole blocks under the picture, wording untouched - the
  Meta terms box and cross-sell note, the AI page's closing line, and the last
  LIAA fact plus its programme link. Rows where a screenshot or portrait is the
  taller side were left alone. Measure with lazy images forced to load, or a
  2px unloaded image reads as a 146:1 row.
- **No SEO case on our own site yet.** Search Console, read 10 Oct: since the
  move clicks are up 12% on the month before, but down 55% on the same weeks
  last year while position and query count improved. Publishing that would
  undercut the SEO page; re-read in January 2027. The numbers are in the Power
  Up folder (`05-seo-baseline.md`), not here, because they go stale.
- **`lv:review` skips a `.md` file without front matter** (it strips front
  matter by splitting on `---`, so the text comes out empty) and still reports
  "0 findings". Give a temp file `---\ntitle: x\n---` first. Findings taken
  this pass caught real grammar too: "Bez maksas" (not "Bezmaksas") as an
  adverb, and the debitive takes the nominative ("kas lapai jāpanāk", not "ko").
  Declined on purpose: anything rewording the no-fee clause, the fixed rung name
  "iepazīšanās zvans", and the plain "cik maksā viens klients".

## Services pass: Google Ads page, proof on the hub, fixes from a design audit (3 Nov 2026)

Owner: *"for Mārketinga skola services on website, keep improving them in both
content and design and keep going for as long as you can."* Priorities came
from Search Console and GA4 (read in the owner's Chrome, read-only; the numbers
are in the vault, not here) and a viewport-by-viewport design audit.

- **`/google-ads-pakalpojumi/` is the Google Ads service page.** About 2 800
  impressions a quarter for "google ads pakalpojumi", "google reklāmu
  pakalpojumi" and the agency queries landed on the blog post
  `/google-reklamas-agentura/`, while the homepage already said "vadām Meta un
  Google reklāmas" and no page sold it. Every position on it is published in
  that post (the client owns the account, reports start from the cost of a
  client, the first three months, no guaranteed first place, fee and budget
  shown apart) or on the Google Ads course page (Kristaps). **Deliberately
  absent: the Meta no-fee clause, the Meta ad-spend floor and the three-month
  term**, which are Meta terms only, and any price or minimum budget, which
  the owner has not set. **Owner sign-off needed**, like `/majaslapu-izstrade/`.
  It is in the nav, the footer, the hub (tile 02, so the grid is a full 3x3),
  `llms.txt`, and the four Google posts link it instead of `/pakalpojumi/`.
  Its header is `motifs/google-ads.njk` from the slot `hero-google-ads`
  (a browser with paid search above Shopping cards, plus a result chart),
  ground-matched and built as pieces like every other header.
- **The nav says "Facebook un Instagram reklāma"**, not "Meta un Instagram"
  (Meta includes Instagram, and people search "facebook un instagram
  reklāma"). The Meta page's h1 now leads with the same phrase.
- **`/pakalpojumi/` has proof and questions**: 02 Rezultāti (four stats, each
  naming its client, quoted from the portfolio; two cooperation reviews; the
  rating badges) and 04 Jautājumi. Prices in the answers render from the data
  files.
- **The automation page's example is the AI automation test**, not the page
  check, which the site stopped offering on 11 Oct. The flow and the "Ko robots
  pārbauda" card follow workflow `4YG4HJztvL4OobWv`; change both together.
- **The SEO page shows what was done on this site** (03 Piemērs): kept URLs and
  301s, Schema.org, git-dated sitemap, IndexNow, rewritten descriptions, and
  the real top of `/llms.txt`. No traffic claim: there is still no SEO result
  to publish.
- **Never put a comma straight after `</em>` in a hero h1.** Hero h1s wrap with
  `text-wrap: balance`, and Chrome will break before that comma even as plain
  text after the kinetic word boxes, leaving it alone at the start of a line.
  Reword instead ("…atved nevis pozīcijas, bet <em>klientus</em>.").
- **A page that ends with a form has no cyan button in its closing band**
  (video, automation, the three LIAA pages): the form is the primary action,
  and two cyan buttons in one viewport break the budget.
- **Prices put the euro sign after the number** everywhere, including
  `booking.njk` ("90 € + PVN", never "€90").
- Smaller, all in `style.css` with a comment: `.stats--row + *` gets top
  margin; `.arrow-link::after` spaces the arrow with a margin (a leading space
  inside an inline-block collapses); band steps look the same whether the
  band was written by hand (`.sec--band`) or added by the transform
  (`.sec--alt`); figure descriptions are body-sized and lose their reserved
  lines on phones; booking cards keep the facts under the price
  (`.cell > .price` must not grow); `.scope` stacks into labelled blocks under
  640px; the automation try-card is sticky on desktop; `.tick-list--2col`.
- The phone number is written with a no-break space so "+371" never strands.

## Websites with AI: the King Digital offer, no public prices (4 Nov 2026)

Owner: *"let's make a new offer; website design with AI and price them similarly
to https://kingdigital.lv/ - basically make the same offer."* King Digital
publishes **no prices anywhere** (checked the LV, EN and RU pages, the service
subpages and the sitemap): a fixed price after a requirements review, design in
every project, simple sites "in a couple of weeks", a demo in a few days, free
support for one to two months after launch, and budget bands in the contact
form (under 5 000, 5 000-15 000, 15 000-30 000, over 30 000 €). Asked and
answered: **no public prices, like them**, and the offer **replaces
`/majaslapu-izstrade/`** rather than a second page competing for the same
searches.

- The page leads with AI as the speed ("Mājaslapu ar AI izveidojam pāris
  nedēļās") and splits the work in section 02: AI drafts designs, text, code
  and illustrations; a person decides the offer, edits every Latvian sentence,
  tests forms and tracking, checks a real phone. Section 03 lists four kinds of
  site (landing page, company site, bookings and enquiries, online shop), with
  Starfleet Portraits as the shop example.
- **Three terms are the owner's to confirm** before they are relied on: the
  first design version "dažu dienu laikā", a simple site "pāris nedēļās", and
  the first month of free small fixes after launch. They mirror King Digital's
  and appear in the hero, the steps, the FAQ and the terms box.
- **The form `majaslapa` posts AS `contact`** (`"as"` in `forms.json`, rendered
  as `data-as`): the leads workflow `uSmnXxiT4rUcVAGj` rejects form keys it does
  not list, so a new key would have fallen through to the mailto fallback. GA4
  still gets `form_id: majaslapa`. The type of site and the budget band (under
  2 000, 2 000-5 000, 5 000-15 000, over 15 000 €, bez PVN; finer than King
  Digital's at the low end, where our buyers are) ride inside the message. For
  a key of its own, add `majaslapa` to `FORMS` and `subjects` in *Parse and
  gate*, then delete `"as"`.
- Nav, the hub tile and `llms.txt` call it "Mājaslapas ar AI". The ladder's
  third rung already said website prices depend on the scope.

## Google Ads: conversion tag, lead source, two landing pages (12 Nov 2026)

Owner, before launching Google search campaigns on a 350 $ promo credit
(plan and ad copy in `docs/google-ads-plan.md`): *"optimise the websites and
meta ads pages and add conversion events to them before the launch."*

- **The Google Ads tag loads only after "Piekrītu"**, from `consent.js`, next to
  GA4 and on the same gtag.js. `site.json` `googleAdsId` is the account
  (AW-18563708225, account 629-727-4403, billing SIA Stonks) and
  `googleAdsLabels` maps a GA4 event name to a conversion label: `msTrack` sends
  a Google Ads `conversion` (with `transaction_id`) for any event that has one.
  Today `generate_lead` goes to "Lead" and `contact_click` to "Contact", the
  actions Impromotion's site already uses; conversions are credited to the
  clicked ad, so the two sites cannot mix inside a campaign. Own actions for
  Mārketinga Skola are a label swap in `site.json`.
- **Every WhatsApp link counts as `contact_click`** (main.js matches `wa.me`),
  not only the float with `data-track`. The Meta page's closing WhatsApp
  button had been tracked by nothing.
- **Every lead carries its source.** main.js stores the visit's first utm tags
  (or "google / cpc" for an auto-tagged click, or the referring site) in
  sessionStorage `ms-src`, and forms.js adds `source` plus a last message line
  "Avots: …". The leads workflow keeps it in `details` and the alert e-mail
  shows it, so leads from visitors who refused cookies are still attributable.
  That table is the real count; Google Ads only sees consented visitors.
- **A url field accepts "mana-lapa.lv"**: forms.js prefixes https:// instead of
  refusing it.
- **`/facebook-reklama/` has its own form** (`forms.json` "meta", posted AS
  contact): name, e-mail and the ad budget required, nothing else. Every primary
  button goes to `#pieteikums`, the hero's second button to `#rezultati`, and the
  closing band keeps only ghost buttons, because the form is the primary action.
  Before this, every enquiry had to travel to `/sazinies/` first.
- **`/majaslapu-izstrade/`** got the rating badges in the hero, a button straight
  after the portfolio, and a form where only name, e-mail and the two selects
  are required.
- `.page-hero .rating-row` spaces the badges when a hero carries them.

## Team cards, no frames on cutouts, course reasons grid (4 Nov 2026)

- **A cutout portrait never sits in a bordered box.** Owner: *"remove frame
  around my head"*. `.img img` and `.media` both draw a hairline (and `.media`
  a card fill), which around a transparent cutout is a square frame. Use
  `img--plain` or `media--cutout`; the founder photo on `/sazinies/`, the
  homepage process figure, the Meta and Google Ads course pages all do now.
- **`brand-portraits.mjs` takes `erase: [{x, y, r}]`** (900px square): circles
  the cutout drops, so the backdrop shows there. Transparency only, never new
  pixels, so the "faces are never generated" rule holds. Used once, for the hair
  ball on top of Katrīna's head (*"remove blob from katrīnas head"*).
- **`/sazinies/` team is five cards** (`.team-grid--cards`, owner: *"make this
  section appear cooler; maybe in cards"*): photo standing on the card's floor
  line, name and role below, a cyan bar wiping in on hover. Five in a row on
  desktop; three and two from 1020px down, with the short row centred.
- **The course hub's five reasons are one grid** (`.hgrid--feature`, owner:
  *"add icons ... and make it look cooler"*): the experts card is tall and lists
  the three real instructors with their photos, read from `courseSessions.json`;
  "Pēc kursa" links to the paid consultation. Not `.hgrid--3`, whose empty-slot
  filler would add a sixth block to a full 3 x 2 grid.
