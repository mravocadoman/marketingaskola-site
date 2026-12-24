# Social media pipeline and LinkedIn videos

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

## Social media pipeline (started 11 Oct 2026)

The plan, the decisions and the open questions are in `docs/social-pipeline.md`.
It covers Mārketinga Skola's Facebook page and Instagram, in Latvian, modelled on
the Cowork "social content engine" flow: one standing calendar
(`social/calendar.json`), then three checkpoints (calendar, designs, copy), and
publishing through Zernio only after the owner says yes. Rihards's English
personal pipeline in n8n is separate and stays as it is.

- **Social Latvian is written by OpenAI** (owner: *"it writes better"*):
  `node tools/social-write-lv.mjs [--only=<id>] [--force]`, `gpt-6-astra` by
  default, from each row's English `brief` and sourced `facts`. Then
  `lv:review`; neither check alone catches everything.
- **Every news fact carries its source and date** in `facts`. A post may not use
  a number that is not in them; the tool enforces it.
- **The look is settled (13 Oct 2026): version A**, every post on the site's
  canvas `#020d1c` with the ledger devices, rendered by `tools/social-render.mjs`.
  Previewed and rejected the same day: cyan type-only covers alternating into a
  checkerboard (owner: *"I liked the 1st version better"*), and a lighter
  `#0e2743` ground with a cyan top edge. The fix for "it does not pop in a dark
  feed" was motion, not colour.
- **Every carousel cover is a 6 s video** (`"motion": true`, owner: *"love
  it"*): the artwork takes itself apart and assembles again from the same pieces
  the site headers use. `piecesSvg` is exported by `tools/build-motifs.mjs`,
  which now runs its build only when called as a script; the site's 67 motifs
  rebuilt byte-identical after that change. The loop opens and ends on the
  finished cover, so any thumbnail frame is complete. Motion is ~5x the site's
  motif-in, because 12px at 1080 wide is 4pt on a phone.
- **Post shape, from the research in `docs/social-pipeline.md` (13 Oct 2026):**
  a carousel is cover, hook slide, 4-6 points, closing: 7-9 slides. Slide 2
  is a hook of its own because Instagram re-shows a skipped carousel from it.
  Covers are a number, a contrarian claim, a named mistake or a how-to, with
  the search keyword early, and a number on the cover must match the numbered
  slides. **Posts carry no links**: Facebook reportedly caps affected Pages at
  2 link posts a month and link posts get the fewest views, Instagram caption
  links do not click. Captions end on save, send-to-a-colleague or a question,
  then "Saite profilā."
- **Lead magnets (13 Oct 2026):** a calendar row with `magnet: {keyword,
  slug, title, items}` puts the keyword on the cover as a cyan bar and closes
  on a gate slide; people comment the keyword and Zernio's comment-to-DM sends
  the guide. **Each guide is a blog post** (owner, 13 Oct 2026: the
  magnet is "a blog post with all sections, guides, graphics in the current
  style, headers, animations ... and then CTA to our automation services"),
  built by `node tools/magnet-post.mjs social/magnets/<slug>.json`: OpenAI
  drafts the Latvian under `tools/_lv-rules.mjs` and the tool STOPS with an
  lv-review report; the second run adds the infographic and the fixed
  automation CTA, generates cover + infographic, builds the animated header,
  and wires categories and the calendar. Proofread the infographic's Latvian
  every time. Prompts in posts are ```text fences (`.prose pre`).
- **The guides are gated behind a newsletter sign-up (13 Oct 2026).** Owner:
  *"gate the lead magnets behind emails, so they get access when they sign up
  for our mailing list."* A post with `magnet:` front matter carries
  `<!-- gate -->` before its first ```text section and `<!-- /gate -->` before
  the CTA (magnet-post.mjs puts both in); `post.njk` renders the first part,
  then the gate panel (`form("gids")`, e-mail plus a newsletter consent of its
  own), then `.gated`, then the public CTA. A sign-up posts to the leads
  workflow as form `gids` with consent `materiali` and gets a welcome mail
  carrying the guide's link (only a `/slug/` path is ever echoed). The scheduled
  task `newsletter-signups` adds new `materiali` rows to the Sender group
  Jaunumi daily. **Soft by design:** the text is in the HTML for search,
  declared with `isAccessibleForFree: false` + `cssSelector: .gated` in the
  BlogPosting, and one sign-up (`localStorage ms-gids`) opens every guide on
  that device; a failed send unlocks too, so our outage never locks a reader
  out. Captions say "nosūtīsim saiti privātā ziņā", never "bez e-pasta".
  `/meta-reklamas-ar-claude/` adapts the owner's English ADS kit (never name the
  store); `/ai-teksti-latviski/` shows the real prompts of `social-write-lv.mjs`
  and `lv-review.mjs`, so change it when they change. Backlog and the LinkedIn research behind it are in
  `docs/social-pipeline.md`.
- **The 2-3 Nov 2026 Batch One guides were taken down on 24 Nov 2026** (owner:
  *"AI slop posts, they dont give any value"*). Seven posts translated from Rihards's
  English kits (`/ai-kvalitates-kontrole/`, `/leti-leadi-dargi-klienti/`, the Monday
  report, the Black Friday audit, the nine-automation department, the e-commerce
  build log, the Python carousels) 301 to `/facebook-reklama/`,
  `/marketinga-automatizacija/` or `/blogs/` in `src/.htaccess`, and their upcoming
  Notion rows carry **EN only**. **Never turn an English Batch One kit into a site post
  again.** A Latvian guide has to be written for this site's reader, and the owner reads
  it before it ships.
- **Post artwork never ships with the site:** `social/art.json` is its own
  manifest, generated into `social/art/` with `generate-images.mjs
  --manifest=social/art.json --out=social/art`, then ground-matched and trimmed
  to the drawing. Subject-explicit, objects only. Pictures with several
  separate objects animate best: one big shape gives a fade, not a build.

## Motion videos for Rihards's LinkedIn lead magnets (14 Oct 2026)

`tools/record-html.mjs` renders an HTML scene to a 20 s 4:5 MP4 frame by frame (tempo 0.7);
five templates in `social/motion/templates/`, one JSON spec per post in
`social/motion/specs/`. Everything else (rules, hosting, the Notion
`=== VIDEO URL ===` marker) is in `social/motion/README.md`. **Three colours
only: whity, cyan, dark blue** (owner: *"dont invent the random blue color"*).
The weekly scheduled task `lead-magnet-videos` makes one for every upcoming
lead-magnet post that has none, alternating with carousels.
