# Look, layout, motion, imagery, motifs, hero, header

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

## The site is black (30 Dec 2026)

Owner: *"change the slides backgrounds, and my entire website's background to black."* Older entries below still
say `#020d1c`, `#00152c`, `#051e35`, `#0e2743`: read them as the tokens they were.

| Token | Was | Now |
|---|---|---|
| `--canvas` | `#020d1c` | `#000000` |
| `--card` | `#00152c` | `#0e0e0e` |
| `--card2`, `--well` | `#051e35` | `#181818` |
| `--band` (card, well inside it) | `#0e2743` (`#1a3a5c`, `#1d4166`) | `#1f1f1f` (`#2b2b2b`, `#363636`) |
| `--navy-ink` | `#00152c` | `#000000` |

- **Surfaces are neutral greys, never navy**: a navy card on black reads as a leftover. The band keeps its 1.27:1 step.
- **The artwork was recoloured, not redrawn.** Every navy-ground picture had its black point moved from the old canvas to
  black and its dark navy fills made neutral; greys, white and cyan stayed. Then `npm run motifs`, `npm run derived`.
- `match-ground.mjs` and `build-motifs.mjs` now treat black as the ground. **Social carousels are still navy**: their art
  needs `match-ground.mjs --canvas=020d1c`, and `social-render.mjs` passes that canvas to `piecesSvg` itself.
- White article infographics keep navy ink on white. The newsletter template still has its navy header.

## Sections had to separate, and the page was too dark (3 Oct 2026)

Owner: *"make the sections in the website easier to separate; probably applying
section breaks or putting slightly lighter background for contrast... Right now
its very dark and imo not pleasant to read."* Measured before changing
anything, and it was two separate faults:

- **The separator between sections was a 1.19:1 hairline** - `--line`, 8% white
  on near-black. That is barely above invisible, which is the whole of "I can't
  tell where a section ends". It is `--line-strong` now, a token that already
  existed: **1.54:1**.
- **The canvas is effectively black.** `#020d1c` is **L\* 0.4**, with white
  headings at **19.5:1** and body at 13.4:1 against it. AAA asks 7:1. Being two
  to three times past it is the halation range, where white on black shimmers
  and tires the eye. **That part is NOT fixed** - see the end of this section.

**`--band: #0e2743` is the one lighter surface**, 1.29:1 above the canvas, and
`.sec--band` was moved onto it as well, so there is one band treatment rather
than two. Inside a band `--card` lifts to `#1a3a5c` and `--well` to `#1d4166`:
a card on a band must stay above its ground or it reads as a hole. Text on the
band measures body 10.4:1, muted 5.8:1, headings 15.1:1.

**Which sections get banded is decided by the `sectionBands` transform**, not by
CSS. `:nth-of-type` counts `<section>` elements regardless of class and the
hero is one, so a CSS rule would key the pattern to element position and flip it
whenever a section was added - that was the fault in a version proposed the day
before. Three rules, each load-bearing:

- **A hero is never banded, and never resets the rhythm**, so the first content
  section stays plain and the page opens calm.
- **A section containing a motif is never banded.** In-page motifs are frameless
  and the pieces SVG paints no ground, so the section colour shows between the
  pieces while each piece carries a one-cell margin of `#020d1c` - a lighter
  ground would draw a dark halo around every piece. Checked on the built site:
  33 bands across 18 pages, **none** containing a motif.
- **An existing `.sec--band` or the closing `.cta-band` counts as a band**, so
  two never touch and read as one tall block.
- **A section containing a card grid (`.hgrid`) is never banded** (added
  11 Oct 2026). Owner, shown cards on the band - first a dark grid on the
  lighter section, then the cards in the band's own colour: *"I'm still not
  happy with the lighter background version."* The band is for running text,
  steps and FAQs; a grid of cards is already divided by its hairlines.

`/pakalpojumi/` therefore gets no new band at all - all three of its sections
carry motifs - and keeps only the process band it already had. That is correct,
not a bug.

**Corrected 5 Oct 2026, a defect the first version shipped with.** The adjacency
rule only looked BACKWARDS, so the last content section could be banded hard
against the closing `.cta-band`. The decision is a second pass over the whole
list now, and it looks forward as well. In the same pass the `.cta-band` was
reclassified as a **closer** rather than a band: it is `--card` `#00152c`, a
different surface from `--band` `#0e2743`, so a band may sit against it and the
two still read as two blocks. Only two SAME-coloured bands must never touch.

**Adding a motif to a section takes it out of the rotation**, which shifts every
band after it. That is how it should work, but it means a tile grid gaining
artwork re-flows the page's rhythm - check the sequence afterwards rather than
assuming. The homepage's three course tiles did exactly this on 5 Oct.

**Still open: the canvas itself.** Lifting `#020d1c` off black is what would
actually answer "unpleasant to read", and it is a bigger job than a token:
**137 generated images and 66 motif includes are ground-matched to that exact
value**, and each piece carries a margin of it, so every hero would show faint
halos until `npm run ground` and `npm run motifs` are re-run against the new
canvas and `npm run test:motifs` passes. Offered and not taken yet.

### The monitor that catches it (2 Oct 2026)

`npm run check:uptime` / `.github/workflows/uptime.yml`, daily at 05:17 UTC.
Five pages, one plain GET each; it e-mails only when something is wrong and
writes nothing at all on a good day, which is what the owner asked for.

- **It runs on GITHUB ACTIONS, and that is a measured decision, not a
  preference.** The first version ran the fetch in n8n and every single url
  came back `202` with `sg-captcha: challenge` - SiteGround's bot challenge
  answers n8n Cloud's IP, so the monitor would have been permanently blind
  while looking healthy. GitHub's runners get the real pages (the deploy's own
  smoke test reads 67 urls from there on every run). **Measure this before
  moving the probe anywhere** - the obvious reasoning, that n8n fetches the
  page check's urls fine, is wrong, because those are other people's sites.
- **A challenge is never an alert.** If GitHub is ever challenged too, every
  url reports `SKIP` and the run exits 0. A monitor that cries wolf each
  morning is one nobody reads.
- **No cache-busting query, and no conditional headers.** Both would walk
  straight past the thing it exists to catch. It sends exactly what a
  first-time visitor sends.
- **A `DOWN` url is fetched a second time five seconds later** before anything
  is sent. One blip must not e-mail anybody.
- The e-mail comes from the n8n workflow **"Mārketinga Skola — lapas
  uzraudzība"** (`thqrVJkzibX4NhZ0`, `POST /webhook/uptime?k=`), because a red
  GitHub run is a weak signal here - this file records how two days of red
  deploys trained everyone to wave them through. The webhook URL and key live
  in the repo secret `UPTIME_HOOK`; with the secret unset the probe still runs
  and still fails the job, it just sends no mail.
- **The n8n side prints nothing it receives.** The probe posts only
  `{path, status}`; the Code node matches each path against its own fixed list
  and reads the status as an integer, and every sentence in the mail is written
  there. Same rule as the other public webhooks.
- **To test the alert path:** run the workflow by hand with the `extra` input,
  or locally `BASE=http://127.0.0.1:9 UPTIME_HOOK=... node tools/check-uptime.mjs`,
  which reports all five as unreachable and sends the real e-mail. Verified
  that way on 2 Oct 2026.

**Not built, and worth knowing it is missing:** nothing notices if the cron
itself stops running. A dead-man's switch on the n8n side (no report for 48 h
→ e-mail) would close that, and needs somewhere to keep the last-seen time.

## v7 "alive": the site responds (9 Oct 2026)

Owner: *"make the design interactive, cool and a bit funky while retaining
professionalism and the color scheme... play with the cyan accent, make bold
underlines, cool animations"*, then *"we don't have to go as far as
impromotion, but make this one at least somewhat fun."* Impromotion
(`~/Impromotion`, same owner) was the reference he named; its MECHANICS were
borrowed - spring easing, hard offset shadows, bold underlines, a kinetic
headline - and its look was not: no pills, stickers, tilted cards, pink or
handwriting. Palette, square geometry and the ledger devices all stay; what
changed is how things respond. The block is commented in `style.css` under
`v7 "ALIVE"`.

**Three older rules are relaxed, only this far:**
- **box-shadow:** HARD offsets only (no blur, no spread, no glow), and only on
  something hovered, pressed or a hero result card;
- **translate on hover:** buttons and clickable cards lift;
- **cyan budget:** cyan may be a SURFACE where it marks an action - a lifted
  card's block, a link flooding, a ghost button filling. Body text, headings at
  rest and backgrounds never turn cyan.

**The devices:**
- `--ease-spring` / `--ease-out` tokens. Hover and focus use them at fixed
  short durations, never multiplied by `--motion` (slowed feedback reads as lag).
- **A card lifts only if it is a link** (`.cell:has(> .arrow-link)`,
  `.course-tile:has(.arrow-link)`, `.post-card`): `--lift` 6px onto a cyan
  block. A lift promises a click. Cells that lead nowhere keep the older 2px
  cyan edge wipe, and lifting cards have it switched off - beside the block it
  read as a three-sided frame.
- **The lift uses the `translate` property, not `transform`**, because
  `.reveal` animates `transform` on the same element. `.reveal` also declares
  its own `transition`, which replaces the card's list, so revealed cards
  carry both in one higher-specificity rule. And the reveal stagger sets an
  inline `transition-delay` that applied to EVERY transition - a late card
  also lifted late - so main.js clears it once the entrance has finished.
- **Buttons:** primary lifts onto a hard white offset (cyan on paper, where
  white vanishes); ghost floods cyan from the left and does not lift.
- **Keyword underlines:** `<em>` inside an `h1`/`h2`/`h3` (or `.hl`) is a bold
  cyan bar through the descenders, drawn in when its section reveals. ONE word
  or phrase per heading, the one the reader should leave with. 17 page heroes
  and every homepage section heading carry one; other pages' section headings
  do not yet. A front-matter `heroTitle` takes `heroMark:` instead (the `mark`
  filter), because heroTitle is also read as plain text by the schema graph
  and the WhatsApp message.
- **Kinetic headline:** main.js wraps each hero `h1` word in a clipping box so
  it rises out of the line. The `h1` keeps its full text as `aria-label` and the
  spans are `aria-hidden`. **No per-letter hover hop** - it shipped for a day
  and was removed, owner: *"don't make the letters in header change like for
  impromotion during hover... this is not that funky of a website."* That is
  the calibration for this whole layer: motion that RESPONDS, nothing that
  performs.
- **Links in running text** (`main p > a`, `main li > a`, minus TOC, chips and
  meta) carry a 2px cyan underline that floods to a highlighter on hover, with
  NAVY ink - `--canvas` is white inside `.paper`, and white on cyan is 2.2:1.
- Eyebrow index is a solid cyan chip, nav underline 3px and sprung, the rocket
  logo lifts off on hover (full opacity - fading the logo was the one hover that
  made something LESS visible), an open FAQ gets a cyan inset bar.
- The `linear-gradient(var(--cyan), var(--cyan))` in these rules is ONE colour,
  a flat fill - the only way to animate a bar's width on an inline element
  without markup. The no-gradients rule is about colour ramps.
- Reduced motion keeps every state and drops every movement.

**Tried and rejected the same day:** a tilted cyan ticker strip carrying the
service list. Owner: *"this doesnt fit the theme at all."* It was Impromotion's
vocabulary, the only thing that tilted or moved on its own. Nothing here does.

### Section headers are top-aligned (9 Oct 2026)

Owner: *"in this alignment, the body text reads before the headline, because
it is higher."* `.sec-head` bottom-aligned its two columns, so a long intro
started above the heading. The eyebrow now runs full width on its own row and
the heading and intro sit under it TOP-aligned, intro dropped 0.35em so its
first line sits on the heading's. All 155 headers share one shape - a `<div>`
holding eyebrow + `h2`, then an optional `p.lead` - so that div is
`display: contents` and no markup changed. **Keep that shape** for new
sections, or the grid areas will not find the pieces.

### Smaller fixes the same day

- **`.audio-embed`** for Spotify: an episode card is a fixed 232px, so inside
  the 16:9 `.video-embed` the rest of the box was a black slab. Its 12px radius
  is Spotify's own card radius, not ours.
- **Empty grid slots:** an incomplete last row in `.hgrid--3` exposed the
  grid's line-coloured background as a grey block. A canvas `::after` filler
  takes the slot, counted per layout (three columns above 980px, two to 641px);
  a last `.cell--wide` already spans its row.
- `.cell .chip-row` gained a top margin - profile links sat flush on the bio.

## The homepage hero is real work (9 Oct 2026)

Owner: *"in the header of the main site, the picture HAS to be something more
interesting... a cool video, or render image with chatgpt or gif, but it has
to be cool."* The answer is not a better illustration: it is the agency's own
ads. `src/_includes/hero-reel.njk` is a square-cornered feed-ad card playing
`src/video/hero-reel.mp4` - a silent 15.2 s cut of four real ads, Fitosauna and
Lumi mājas alternating, 665 KB, poster `hero-reel.webp` 23 KB - with a
"Sponsorēts" bar whose brand name follows the cuts, and two result cards with
real case figures (The Brew Company ROAS 13,36, Četras Zoles 36,34).

- **Each result card names its own client.** Neither video client has published
  results, so no clip may sit beside a number as if it produced it. If a
  Fitosauna or Lumi result is ever published, it can go on a card - labelled.
- **Playback:** only at 981px and up (phones get their own horizontal reel,
  below), never under reduced motion or Save-Data, and only while on screen. The cards count up after they pop in and drift a few pixels
  against the cursor (`--px`/`--py`).
- **The stats moved into the left column**, under the buttons: as a full-width
  row they were pushed below the fold by the card's height. At 1280x820 the
  whole hero now fits; phones are unchanged.
- **The Fitosauna clips END on a white logo card** - a bright slab in a dark
  hero - so only openings were cut. To rebuild or recut (then update `cuts` in
  main.js, the brand-sync table):

```
cd src/video && ffmpeg -ss 0.0 -t 3.8 -i fitosauna-2.mp4 -ss 0.0 -t 3.8 -i lumi-1.mp4 \
  -ss 0.2 -t 3.8 -i fitosauna-1.mp4 -ss 2.6 -t 3.8 -i lumi-4.mp4 -filter_complex \
  "[0:v]scale=480:854,setsar=1,fps=25,setpts=PTS-STARTPTS[a];[1:v]scale=480:854,setsar=1,fps=25,setpts=PTS-STARTPTS[b];[2:v]scale=480:854,setsar=1,fps=25,setpts=PTS-STARTPTS[c];[3:v]scale=480:854,setsar=1,fps=25,setpts=PTS-STARTPTS[d];[a][b][c][d]concat=n=4:v=1:a=0[v]" \
  -map "[v]" -an -c:v libx264 -preset slow -crf 27 -pix_fmt yuv420p -movflags +faststart hero-reel.mp4
```

  This ffmpeg has **no WebP encoder**: write the poster as PNG and convert it
  with sharp.
- **Service-page headers were deliberately left alone** (owner: *"leave
  pakalpojumi as is for now"*). Blog posts keep their assembling motifs.

### Phones have their own reel, horizontal, under the headline (9 Oct 2026)

Owner: *"create a similar video in the header for mobile but horizontal, from
horizontal examples in video section"*, then *"put the video directly below
headline"* and *"cut out few horizontal clips from the vertical videos too for
diversity."* `src/_includes/hero-reel-wide.njk`, shown only under 981px, sits
between the `h1` and the intro: headline, playing ad, then the words and the
buttons. `src/video/hero-reel-wide.mp4` is 18 s, six 3 s clips, 972 KB at
854x480: Dares4Us, Fitosauna, AmpsUp, Lumi mājas, Dares4Us, AmpsUp. The brand
in its ad bar follows the `cuts` table in main.js's `startReel` call.

- **The horizontal sources are private Vimeo embeds** (Dares4Us 1182622594,
  AmpsUp 1182622532) and answer `401` to any direct request, with or without a
  referer. What works: open `/video-reklama/` in a browser, navigate the tab to
  the iframe's own `src` from that page, read `window.playerConfig.request.
  files.hls` there, and fetch the 720p variant of the HLS master with ffmpeg
  (`-map 0:v:0 -an -c copy`). The browser tool cannot see a cross-origin
  frame's network traffic, which is why the config route is needed. The 720p
  sources are NOT in the repo. **Dares4Us ends on an 8 s logo and "Download
  now!" card** - cut before 29 s.
- **Fitosauna and Lumi are 16:9 slices of the 9:16 clips** - `crop=480:270:0:Y`
  then lanczos up to 854x480, Fitosauna-1 at Y=220 from 0.3 s, Lumi-1 at Y=230
  from 13.2 s. Choose Y by sheeting frames across the WHOLE clip, not one
  frame: a face must stay in the band for all three seconds (Lumi-1's opening
  failed - he bends out of it), and the burned-in captions sit in the lower
  third, where a band that half-cuts them looks broken. 480px sources make
  these a little softer; fine at phone size.
- **The card has no bottom bar on phones.** The whole card is the link, and a
  button-like strip directly above the real call to action read as a second
  button and pushed that button past the first screen. Measured: the primary
  button ends at 773px on 375x812. On a 360x740 phone it ends 24px below the
  first screen - the accepted cost of putting the video first.
- **The client logo strip no longer reaches a phone's first screen.** The
  14 Sep note made that a goal; the owner chose the video for that space.
- **The local preview server ignores HTTP range requests** (`tools/serve.cjs`
  answers 200 to a range), so a browser cannot seek in a video there - every
  seek lands on 0. Production answers 206. Playback and looping do not need
  seeking; do not debug a reel by seeking on localhost.
- A preview tab that is not on screen (`document.hidden`) neither paints
  playing video nor runs IntersectionObserver, so the reel looks black and
  stuck at 0 s there. It is not broken; check it in a visible tab or by
  drawing a frame to a canvas.

## Two surfaces: dark canvas + light paper (v6, 20 Aug 2026)

The marketing site is dark; **long-form reading is on white paper** (owner:
"keep white background for the blog posts; and part of other content too where
it helps with readability").

- `.paper` is a **token-flipping wrapper** — it redefines --canvas/--card/
  --line/--heading/--body/--muted/--link, so every existing component (cards,
  faq, tick-list, stats, forms, buttons) works inside it unchanged. Use
  `.paper` for any dense reading zone; `.paper--tint` for a #f6f9fc variant.
- **On paper, cyan is DECORATIVE ONLY.** Interactive text uses --link #01608c
  (5.9:1 on white); cyan text on white is banned (2.2:1). Buttons on paper are
  navy fill / white text — a cyan slab on white is too loud.
- Blog **articles** are paper; the blog **index and category pages stay dark**
  (they are navigation, not reading). Article structure: dark `.page-hero`
  (chip, h1, `.article-meta` with date + reading time) → generated cover in
  `.media` → `.paper > .article-shell > .article-grid` (`.article-body` in a
  640px column + sticky `.toc`) → dark `.cta-band` → dark related posts.

## Imagery pipeline (generated brand artwork)

Every non-photographic image on the site is generated flat brand artwork.

- `src/_data/imagery.json` — the manifest: one entry per slot with
  `id, page, placement, aspect, alt, prompt`. The id IS the filename.
- `npm run images` → `tools/generate-images.mjs` calls the OpenAI images API
  (`gpt-image-2`, medium quality) for every slot with no file yet, then
  converts to webp at 1600px/q80. `--force`, `--only=<id>`, `--limit`,
  `--quality`, `--model` supported. Output: `src/img/gen/<id>.webp`.
- `npm run covers` → `tools/apply-covers.mjs` points each post's front-matter
  `image:` at `/img/gen/cover-<slug>.webp` and keeps the original WordPress
  cover in `legacyImage:` (`--revert` restores it).
- **Art direction** (house style is appended to every prompt by the generator,
  edit it there to re-tune the whole set): flat editorial vector on solid
  #020d1c, ONE accent (cyan #03c3f8) plus white and #8ba3bd grey, generous
  negative space, subtle grain. **Never**: gradients, glow, 3D, and above all
  **no text/letters/numbers/logos in the image** — the site is Latvian and
  baked-in type is unmaintainable (the old WordPress covers had headlines
  burned in, which is why they clashed on the dark canvas).
- **The API key lives in `.env` (gitignored, never committed).** `.env.example`
  documents the variable. Rotate the key if it was ever pasted into a chat.
- **In-article infographics (3 Sep 2026) — the one place text in pixels is
  allowed.** Owner: *"OpenAI image 2 is very good with Latvian texts, so do
  proper infographics."* Slots with `"style": "paper"` get the white-paper
  typography brief (navy ink, cyan accent, Inter-like type) and their prompts
  carry the exact Latvian strings in «guillemets»; generate at
  `quality: "high"` and proof-read every image — regenerate with
  `--force --only=<id>` on any misspelling. The `infographic` shortcode —
  `{% infographic { id, title, items } %}` — renders the image plus a
  collapsible text version (`<details class="infographic-text">`) so the
  content stays accessible and indexable. It renders nothing until
  `src/img/gen/<id>.webp` exists. Six articles carry one each. Covers and
  page artwork stay text-free.

## Team photographs — brand accents YES, new people NO

History, so nobody relitigates it:
- A first pass restyled the portraits through the OpenAI image-edit endpoint and changed
  backgrounds, lighting and one person's hair colour. Owner: *"why did you change the people
  in the images, my team members… revert them!"* — reverted.
- A pure local colour grade was then judged too weak. Owner, 21 Aug 2026: *"edit them like you
  did this guy in the main page, use openai api and add the cyan elements/accents, not just
  change the shade slightly."*

**The settled rule: team faces are NEVER generated.** `images/edits` is a *generation* call —
it re-draws the whole picture and repeatedly substituted different people. Owner: *"you changed
their faces to someone else"*. Prompt engineering did not fix it and must not be relied on.

**No generated person may stand in for a real one.** The homepage process
section used a GENERATED stock figure (`home-process-portrait`) in a founder
role; it is replaced by `rihards-founder-brand.webp` and that manifest slot is
deleted so `npm run images` cannot recreate it. `aspect` in the PORTRAITS list
sets the FRAME shape only — a taller frame draws more backdrop, it never crops
or stretches the photograph. Match the slot exactly (`.media--portrait` is 3:4)
or object-fit:cover silently crops the result.

**The portraits carry NO field of their own since 5 Oct 2026.** The tool used to
paint a solid `#020d1c` rectangle behind the cutout, which was invisible while
every page was that colour - and became a dark tile on every portrait the moment
banded sections arrived two days earlier. Owner, seeing the team wall: *"fix then
the backgrounds of these pictures too, or change section color."* Now only the
cyan disc and the white arc are drawn, so the figure sits on whatever is behind
it: canvas, band or card. **Prefer this to painting the band colour in** - the
same files appear on three different grounds, and a painted field is wrong on
two of them and stale the next time a colour changes.
- The backdrop guard moved with it: it tested that background pixels MATCHED the
  drawn navy, and now tests that they are CLEAR (alpha < 10). It still catches
  the failure it exists for - an opaque cutout leaves the photograph's own
  background at full alpha, which fails both that and the pixel test.
- `.team-card img` and `.instructor-card img` lost their 1px borders at the same
  time: a border around a cutout frames an invisible square.
- **The tool could not run on a Mac at all until 5 Oct 2026.** It rewrote `/`
  into `\` when building the source path, so every photograph read as missing -
  the same Windows-ism that was fixed in `check-site.mjs` on 2 Sep.

`npm run portraits:brand` → `tools/brand-portraits.mjs` (non-generative):
1. sharp square-crops the ORIGINAL photograph;
2. `tools/_matte.mjs` produces an alpha cutout with a local ONNX model — it decides
   *transparency only*, never colour. It runs in a SEPARATE PROCESS: loading libvips (sharp) and
   onnxruntime together dies with a GLib-GObject error on Windows;
3. the navy field, cyan disc and white arc are drawn as flat SVG;
4. the original RGB is masked with the matte's alpha via `composite(blend:'dest-in')` and
   composited over that backdrop.
   *Not* `joinChannel` — it silently loses the alpha at PNG encode and the original background
   survives. *Not* the matte library's own RGB — it resamples internally (~1.6/255 drift).

The tool self-verifies and fails loudly:
- **subject pixel diff vs the original must be ≤2.5/255** (~1.0 is alpha-compositing rounding);
- **backdrop coverage must be >95%**, which catches an opaque cutout that would make the pixel
  check pass trivially. Compare the backdrop *colour*, never "differs from the source" — Madara's
  original background is already near-black, so that test wrongly reported 4.5%.

Sources stay in `src/img/YYYY/MM/…` and are the source of truth. `npm run portraits`
(`tools/grade-portraits.mjs`) is the plain local-colour-grade fallback.

## Marks and white-slab artifacts

`.img--card` (`background:#fff`) is **deleted**. It faked white paper behind
artwork that was already transparent, punching a light hole in the dark canvas.

- `npm run marks` → `tools/tone-marks.mjs` recolours transparent MARK artwork to
  `#c9d8e8` through its own alpha, the same trick as the logo normaliser. Used
  for the EU funding lockup: single-colour reproduction on a dark ground is what
  the EU emblem guidelines provide for, and the source was already monochrome.
  **The mask must be an image that still has an alpha channel.** Passing an
  extracted greyscale buffer masks nothing — a b-w PNG is fully opaque, so
  `dest-in` keeps every pixel and you get a solid light slab, the exact artifact
  the tool exists to remove. The tool fails unless ink coverage lands between
  3% and 70%; the upper bound is what catches that failure.
- The **Meta certification badges are deliberately NOT toned.** They are already
  brand-coloured on transparent and read fine on navy; flattening them to one
  tone would destroy an official badge. They just use `.marks`.
- Real screenshots (portfolio) keep their own light UI and use `.img--shot` — a
  hairline frame, no white padding.
- The EU funding notice moved out of an orphaned centred card at the foot of
  `/sazinies/` into a `.funding` band closing the contact section, so the legal
  disclosures sit together and the page ends on the founder story instead of on
  a compliance footnote. **The wording is unchanged and still legally required.**

## Client / partner logos

`npm run logos` → `tools/normalize-logos.mjs` rebuilds `src/img/logos/`.
The originals range from 1:1 to 9:1 in aspect with mixed tones and padding, so a
fixed CSS height makes square marks tiny and wordmarks huge. The tool trims each
logo, recolours it to one tone (#c9d8e8) via its alpha mask, and scales it to a
blend of equal-height and equal-area (the geometric mean) so every logo carries
the same optical weight, then centres it on a 300x80 canvas. The markup just
uses `.logo-grid` — a 4-column hairline-celled wall. **No CSS filters and no
opacity fading on logos.**

## Motion (src/js/main.js)

Reveal-on-scroll, ledger stat **counters** (count up preserving "1M", "75 000",
"36,34" formatting — the `.sfx` span is left untouched), article **reading
progress** bar, **TOC scrollspy**, back-to-top, sticky header state, mobile nav.
All of it is gated behind `prefers-reduced-motion` and degrades to a static page.

## Type scale (21 Aug 2026)

`npm run type:audit` resolves every font-size in the stylesheet at 390 / 768 /
1440px and reports how many distinct sizes exist. It found **82 declarations on
40 distinct desktop sizes, 27 pairs within 1px of each other below 30px** —
drift, not a scale. Every new component had been inventing its own size.

Ten steps, desktop: **12 / 14 / 16 / 18 / 22 / 28 / 36 / 48 / 60 / 80.**
Arithmetic at the small end (perceived difference at small sizes tracks absolute
pixels, not ratio); a widening climb above the reading step, because display
type appears once or twice per viewport and needs unmistakable separation.

**The display peak is measure-derived, not ratio-derived.** Latvian compounds
are long and these headings are already capped at 17–18ch, so the hero came down
96 → 80. Do not raise it back without checking a real headline at 1440px.

- `tools/type-scale.json` is the source of truth: the ten tokens plus a mapping
  from every selector onto one of them.
- `npm run type:build` regenerates that mapping by role rules and **fails if any
  declaration is unmapped** — a silently-unmapped selector keeps its old size.
- `npm run type:apply` writes the tokens into `:root` and rewrites every
  `font-size` to `var(--t-…)`. It also refuses to write with anything unmapped.
- Re-run `npm run type:audit` afterwards. Expect 10 distinct sizes, 0
  indistinguishable pairs. That is the check.
- **Every uppercase tracked micro-label uses `--t-micro` (12px) and nothing
  else.** That one rule removed six near-duplicate sizes.

## One reading pattern per page (8 Sep 2026)

Owner, relaying a friend: *"when he looks at the page he's not sure where he's
supposed to look and what to read."* Audited by measuring the rendered
hierarchy, not by eye, and it was two concrete faults rather than taste.

**1. Stat numerals were impersonating section headings.** `.stat .num` sat on
`--t-d3`, the same token as a section `h2`, and shares its weight (600) and
colour (`--heading`). So a numeral rendered at 46px white — pixel-identical to
a section title. `/portfolio/` presented **12 numerals against 6 real
headings**: twice as many false entry points as true ones, which is exactly
what "I don't know where to look" feels like. Numerals now sit one rank down
on `--t-d2`. They are still the largest thing in their own cell by a mile (the
label is 12px), so they keep their punch without pretending to open a section.
The mobile hero had already done this locally. **Do not put `.stat .num` back
on `--t-d3`** — and if a new device wants that size, remember `--t-d3` means
"this begins a section" and nothing else.

**2. Two course pages had no reading path.** `/meta-reklamas-kurss/` and
`/google-ads-kurss/` open 01 Par kursu → 02 Kam paredzēts → 03 Kursa saturs.
`/seo-kursi/` and `/tiktok-kursi/` dropped the reader straight into
`.course-body` with three unlabelled same-size `h2`s and only reached their
first eyebrow halfway down the page, where a "01" then implied the page
started there. Both now carry the full numbered path from the top. **All four
course pages open on "01 Par kursu"** — keep it that way when adding a fifth.

**The anchor is the indexed eyebrow**, not the heading: cyan tick, `01`, a
label, and a rule flexing to the edge inside `.sec-head`. Every content
section on every marketing page now has one — 87 of 88. The single exception
is the featured post card on `/blogs/`, whose `h2` is a post title
(`.post-title`), not a section head, and must stay that way for the blog
index's document outline.

**A `.sec-head` is a TWO-column grid**: eyebrow + `h2` on the left, `.lead` as
its SIBLING in the right-hand column. Putting the intro `<p>` inside the left
`<div>` renders it as body copy under the heading instead of as the lead, and
that is a different-looking section. Two of mine did exactly that and were
corrected the same day.

## Geometry — SQUARE, one decision (21 Aug 2026)

The stylesheet had **seven** corner treatments at once: 8px, 6px, 5px, 4px, 2px,
0 and 50%. Owner: *"too much of a mix of square and rounded… just use one and
stick with it."*

`--radius: 0` and `--radius-btn: 0`. Every ad-hoc 2/4/5/6px radius is gone.
Square is the right half of the choice because the system is already a ledger —
hairline grids, indexed eyebrows, corner ticks on panels, depth from hairlines
and never shadows. Rounded corners were fighting all of it.

**The only circle left is one true dot** — the 3px separator in `.article-meta`.
(The 4px travelling signal on `.logo-strip` was removed on 21 Aug 2026: owner
did not want the dot animation there. The hero dots are the one place motion of
that kind lives.) Containers, images, avatars and buttons are boxes and read as
boxes. If you add a rounded element, you are
reopening a decision that was made deliberately — change the token instead.

## The topbar is a CYAN strip and it sticks (7 Sep 2026)

Owner: *"improve the design of 2nd nav bar (on top) with number and email;
make them always visible; cyan background, dark navy typography."*

**This is the second deliberate exception to the cyan budget**, after the
WhatsApp float. The phone number and the address are the first two things a
service buyer looks for, so they get the one loud surface on the site.
Do not "fix" it back to `--canvas` — it is the owner's call, twice made.

- Ground `--cyan`, ink `--navy-ink` (#00152c) at weight 500. **8.9:1**,
  past WCAG AAA. Never reach for `--muted` here: those three text tiers
  exist for the dark canvas and would fail on this ground.
- **Both bars stick.** `.topbar` is `sticky; top: 0` and `.header` is
  `sticky; top: var(--topbar-h)`, so the contacts never scroll away. The
  token is 32px, 36px under 640px, and **the header's `top` reads it — if
  the strip's height ever changes, change the token, not the rule.**
- Because the sticky chrome grew, `[id] { scroll-margin-top: calc(var(--topbar-h) + 88px) }`
  keeps a linked heading from landing underneath it, and the mobile nav's
  `max-height` went to `calc(100vh - 160px)`.
- The hover hairline that used to be cyan is now navy; the social marks
  invert the strip instead (navy square, cyan glyph).
- **On phones the e-mail stays and the SOCIAL MARKS give up the room.**
  That reverses the 3 Sep decision to hide the e-mail under 640px. At
  375px the two contacts measure 113px and 175px and sit on one line with
  the strip at `--t-micro`; the marks are in the footer anyway. Adding a
  third item to the strip will break that line — measure before you do.

## Header and nav (21 Aug 2026)

- Brand mark **148px** desktop / 132px under 1020px (was 176px).
- Topbar is a utility strip, not a second nav: 32px tall, contacts get a cyan
  hairline that wipes in on hover.
- Nav hover and active share ONE mark: a 2px cyan rule that wipes in from the
  left, replacing an inset box-shadow that appeared instantly and read as a
  different device from everything else.
- Dropdowns animate (fade + rise, rows staggered 30ms apart) and the caret
  rotates. All of it degrades to instant state changes under
  `prefers-reduced-motion` — the menus still work, they just stop moving.

**Two traps, both hit during this change:**

1. **`.dropdown` is a `<ul>`, so `.nav ul` (0,1,1) outranks `.dropdown`
   (0,1,0).** That is why the old rules carried `display: none !important`.
   Removing the `!important` silently left every mobile submenu expanded. The
   fix is specificity, not force: the rules are scoped `.nav .dropdown` (0,2,0).
   Same reason the desktop rule needed `padding: 8px !important` — also fixed.
2. **The caret already owns `a::after` on `.has-children` links.** Adding the
   underline on `::after` merged the two rulesets into one pseudo-element and
   drew a stray box under the parent items. The underline uses `::before`.

`npm run test:nav` drives both, plus the logo sizes, in headless Chrome:
hidden-at-rest, hover, pointer-leave, keyboard focus, mobile collapse and tap,
and horizontal overflow.

## Homepage hero backdrop — drifting dots (21 Aug 2026) — RETIRED 14 Sep 2026

**History only.** The dots were retired when the homepage got a pieces motif like
every other header (owner: *"retire the dots"*): `hero-fx.njk`, its CSS,
`tools/test-hero.mjs` and `npm run test:hero` are deleted, and git has them.
What follows records why they were built the way they were, in case they return.

`src/_includes/hero-fx.njk` puts seven small cyan squares on curved paths behind
the homepage headline. That is the whole effect.

The first version added a hairline lattice, an attribution fan, firing nodes, a
hub and a scan line on top of the dots. Owner: *"thats way too much. no grids or
anything, just some simple animations… the blue moving dots I like."* All of it
is gone; only the dots remain, on more interesting paths.

**It uses SVG `<animateMotion>`, not CSS `offset-path`.** offset-path animates
fine, but its coordinates do not compose with the viewBox transform, so the dots
rendered hundreds of pixels outside the hero. animateMotion lives in the SVG
user coordinate system and scales with the viewBox for free.

**The viewBox aspect has to sit near the hero's real aspect.** It was 1440x620
against an 879px-tall hero; because `slice` scales to COVER, that upscaled
everything 1.4x and cropped ~210 units off each side, throwing three of the
seven dots out of frame. At 1440x900 nothing is clipped on desktop.

**Paths avoid the headline.** Every route runs through the top band, the bottom
band or the outer margins. A cyan dot sliding across the white headline reads as
a rendering artifact, not as design.

**The layer is bounded to `.hero-stage`, not to `.sec--hero`.** The client logo
strip lives inside the hero section too, and an inset:0 layer drifted dots
straight over the logos. Note an `<svg>` is a REPLACED element: with `height`
unset it takes its intrinsic viewBox ratio and IGNORES `bottom`, so the height
must be given explicitly or the layer silently runs past the stage.

**Dropped entirely below 980px** (where `.hero-grid` collapses to one column and
the headline grows into the bands the paths avoid) and under
`prefers-reduced-motion`. CSS cannot pause a SMIL timeline, so removing the
layer is also the only honest way to stop it.

`npm run test:hero` samples every dot eight times over its path and asserts none
leaves the hero box, none overlaps the headline, they are actually moving, there
are no long frames, the layer is pointer-inert and the hero CTA is still
clickable through it. 11/11.

**Founder portrait crop.** `.media--crop-top` (1:1, `object-position: bottom`)
is on the homepage founder figure. The 3:4 frame carries deliberate headroom
above the subject, which made the process section the tallest on the page. The
photograph occupies the bottom square of that frame, so a 1:1 bottom-anchored
crop removes the drawn headroom exactly and takes nothing off Rihards. The
section went 1190px → 1047px, and the steps column is now the tallest element
rather than the picture.

## Homepage and service tiles — imagery pass (3 Sep 2026)

Owner: *"add images for service tiles so it doesn't look so empty; change
the image next to testimonials, looks weird; improve the above-the-fold
hero on mobile."* Done from assets already in the repo (no image API on
this machine):

- **Service tiles** (`.cell--media` + `.cell-media`, 16:10, index in a
  canvas-coloured box on the picture): **generated house-style artwork only.**
  A first pass used real campaign photos (Brew Company, an improv actor, the
  Četras Zoles creatives); owner: *"change the pictures you added on the
  frontpage from old website to stylized images we have now for consistency,
  otherwise it looks quite terrible."* All ten tiles across `/` and
  `/pakalpojumi/` now reuse the existing dark artwork —
  `meta-targeting-band`, `video-formats-band`, `smm-orbit-band`,
  `ai-flow-band`, `konsultacijas-saruna`, `seo-mekletaja-motivs`,
  `kursi-programmas-motivs`. Do not put photographs in this grid.
- **Testimonials are three equal quotes** (`.row.cols-3`), no picture. The
  left column used to hold filler artwork, which also forced the first quote
  into a different shape from the other two.
- **Mobile hero**: e-mail hidden from the topbar under 640px (it is in the
  footer and the WhatsApp float), hero padding cut, stats as three compact
  ledger rows instead of a 340px card, so the client-logo strip reaches the
  first screen at 390x844. Measured, not eyeballed: `npm run test:mobile`
  plus the hero geometry check in the session notes.

## Two artwork languages, settled 5 Sep 2026

After a long exploration the owner settled on two — and only two — treatments.
Everything else was reverted, so do not re-litigate this.

**1. Blog infographics: CUT-PAPER COLLAGE on PURE WHITE.** Every element is
a flat piece of cut paper — crisp edges, slight offsets where pieces overlap,
subtle paper grain — in navy, cyan, pale grey. Big navy numerals, one emblem per
item, and the emblem must plainly read as its own subject (a form panel, an
envelope, a bar chart). **Nothing in the margins**: no decorative shapes at the
left or right edges, no confetti, no background pattern. `PAPER_SUFFIX` encodes
this; each slot prompt describes its own emblems. All six in-article
infographics are drawn this way.

**The ground must be exactly `#ffffff`** — these sit flush on a white article
page, and a cream rectangle pasted onto white is the whole problem the owner
reported. gpt-image-2 keeps a warm cast on some of them however firmly the
prompt asks, and re-rolling returns byte-identical files, so `npm run whiten`
(`tools/whiten-paper.mjs`) fixes it deterministically: it measures the ground
from the four corners and repaints only pixels at or above that luminance with
a low channel spread, leaving every navy, cyan and pale-grey cut-out and its
paper texture untouched. It REFUSES to write when the match covers under 15% or
over 92% of the image, which is what caught a too-tight saturation cutoff —
that threshold is now derived from the ground's own warmth. Cut no shape from
white or off-white paper; it would vanish. Run it after regenerating any
`style: "paper"` slot.

`.infographic` takes its background from `--canvas`, not `--card`, so the
figure matches the page ground on both surfaces.

**On phones the text version leads (5 Sep 2026).** These collages bake their
labels into a 1536px-wide image. In the 602px article column that reads at
~16px, but at 375px the image renders at 333px, so labels land at ~9px and the
notes at ~6.5px — unreadable, and most blog traffic is a phone. Measured, not
guessed. `main.js` therefore sets `open` on every `.infographic-text` under
700px, so the words are visible and the picture supports them instead of
carrying them. Desktop is unchanged (the disclosure still collapses), and with
JS off nothing changes at all — the `<details>` still works as a toggle.
**Do not solve this by shrinking the type in the prompts**: fewer, larger
items per image is the real fix if one ever has to be redrawn.

**2. Course and LP header images: the ORIGINAL house style, subject made
explicit.** Flat colour blocking on `#020d1c`, cyan used sparingly, generous
negative space, asymmetric, cropped by an edge — unchanged. What changed is that
the picture must now SHOW ITS SUBJECT: a viewer should be able to tell what the
page sells from the artwork alone. The old blanket ban on user-interface
elements is lifted, because a phone frame, a search field or a results list is
usually the clearest way to say what a page is about.

**Only four images use treatment 2** — `meta-reklamas-motivs` (a feed post in a
phone), `google-ads-motivs` (paid placement above organic results),
`seo-mekletaja-motivs` (a result climbing the rankings) and
`konsultacijas-saruna` (two profiles either side of one cyan square).

**Three of them were redrawn to fill the frame on 5 Oct 2026.** Their prompts
asked, word for word, for *"the empty left half of the frame"*, *"left third of
the frame empty"* and *"everything is weighted right and cropped by the right
edge"* - correct for a hero, where the empty side sits under the headline
column, and a hole the moment the same motif is shown in a 16:10 tile. Measured
before and after, as share of the frame left empty on each side:
`meta` 60/0 → 13/10, `seo` 41/5 → 5/8, `google` 59/0 → 6/6, with ink up from
15-38% to 20-38% and cyan still 1.4-2.9%. **Tightening the viewBox is not an
alternative**: the ink spans 92% of the height but 40% of the width, so cropping
to it gives a tall box that letterboxes in a wide tile. If a motif is ever drawn
for a hero again, say the drawing spans the full width with an even margin -
never that one side is empty. Owner,
5 Sep 2026: *"dont change anything in the current dark background pages and blog
thumbnails, i like them as they are. Apply the new UI-related style only to
course and LP headers where appropriate."* Every other motif and all 31 blog
covers keep the artwork they already have, and their manifest prompts were
reverted to the text that produced those files — so `npm run images --force`
reproduces what is on disk instead of silently redrawing pages that were
deliberately left alone.

**Ten blog covers were repointed on 10 Sep 2026** — that part of the 5 Sep note
no longer holds for them. Owner, seeing the abstract set on the blog index:
*"change and remake these images to something that's more similar to the topic
they are describing; and re-make the animations from the new pictures."* The
covers for `remarketings`, `konversiju-uzskaite`, `kas-ir-seo`,
`google-reklamas-agentura`, `google-reklama-2025`, `maksligais-intelekts`,
`reklamas-agenturas`, `digitalais-marketings`, `google-ads-pirma-kampana` and
`instagram-reklama` were 19-Aug artwork — a loop, a split circle, a cog, a
funnel — that said nothing about the article underneath. Their prompts now name
the actual subject (a results list, a page button feeding a bar chart, a
campaign tree, a bid auction, a feed advert) in the subject-explicit language
STYLE_SUFFIX has asked for since 5 Sep, and every one was re-traced so the post
header animates the new picture. **Everything else on the blog still keeps the
artwork it has** — the 5 Sep instruction stands for the other 31 covers and for
every page motif.

Two things this pass had to fix by hand, both worth knowing before writing a
prompt in this style: asking for an "auction" got a literal wooden gavel and a
results panel full of interior detail (naming the shapes to EXCLUDE fixed it),
and asking for a post image inside a phone got a large pure-white square — the
light-slab artifact `.img--card` was deleted for. Say "no white anywhere in the
picture" when a large fill is unavoidable.

**What was tried and rejected**, so nobody repeats it: a precision-schematic
hairline redraw of every motif (*"too much of everything in there"*), three
rounds of thin-line white infographics (*"I honestly hate the white infographic
drawings"*), and six alternative design languages — Swiss brutalist, editorial
serif, isometric, riso halftone, data-viz, neon, clay, glassmorphism, Bauhaus,
blueprint. Two lessons worth keeping: banning icons outright makes the model
draw the same meaningless scribble in every column, and three small equal
drawings in a row on a field of white cannot be made to look good at any level
of polish — something has to be oversized or cropped.

## No background decoration on the dark infographics (5 Sep 2026)

`DARK_INFO_SUFFIX` used to ask for a faint construction layer behind the
content: long rules, dashed guides, registration squares and tick scales in
`#16283f`, running off all four edges. Owner: *"whats up with that extra
subtle linework in the edges... we agreed not to use that"* - the same
decision already made about the hero (*"no grids or anything"*). The suffix
now states the dark navy is empty and forbids construction layers, grids,
dashed guides, registration marks and tick scales anywhere in the frame.
Depth comes from the weight of the drawings alone. All five dark-info
images were regenerated.

**Equal drawings on one baseline beat a clever cross-column diagram.**
`info-meta-kampanas-uzbuve` asked for a single hierarchy tree spanning the
three columns. The model gave column 01 a small box with a dangling line and
half a column of dead space while column 03 got a detailed mock, so the three
drawings were different sizes and the picture read as unfinished. Owner:
*"fix this image, its quite ugly"*. It is now three frames of identical size
on a shared baseline, with nothing connecting them. Use that shape unless a
diagram genuinely needs to flow between columns.

## Images must carry content (4 Sep 2026)

Owner: *"I thought we agreed not to use the full-size sections with just one
image without text… when I asked to add images, add it via OpenAI API and
oftentimes with text where it makes sense."*

**A full-width `.media--band` holding one decorative picture and nothing else
is not allowed.** Five of them were removed (`/marketinga-konsultacijas/`,
`/digitala-marketinga-kursi/`, and the three course pages) and their
text-free artwork deleted from the manifest. An image either sits beside copy
in a `.row.cols-2` / `.cell-media`, or it carries its own content as an
infographic.

- **`"style": "dark-info"`** in `imagery.json` is the third generator style:
  the PAPER_SUFFIX permission to render exact Latvian strings, but on the house
  dark canvas. Use it for infographics on marketing pages; `paper` stays for
  in-article ones on white, and the default text-free style for covers and
  motifs.

**All three styles were rewritten on 4 Sep 2026 into the site's own ledger
language** (owner: *"currently look very basic… make them cooler and more
aligned with the website"*). The shared vocabulary is now: left-aligned
headline ending in a cyan full stop, indexed columns (`01` in cyan plus a short
cyan rule, exactly the `.eyebrow` device), hairline separators instead of boxed
cards, square corners only, cyan rationed to under 5% of the frame, and depth
from line weight rather than fill. Motifs read as precision schematics cropped
by the frame, not as flat shape compositions.

**Two corrections came from the owner while tuning it, both worth keeping:**
1. *"why are they simple lines; make them relevant to the subject."* Banning
   icons outright made the model draw the same meaningless scribble in every
   column. Every slot prompt now describes **its own diagram per item** — a
   funnel, a struck-out keyword row, a ranked list — and the style brief
   requires the drawings to differ from each other.
2. *"Icons and people are okay as long as they fit the overall style,
   especially when making the subject more clear."* So recognisable icons and
   simple human figures ARE allowed, drafted in the same thin geometric line
   work. They must never be soft rounded clip art, and never a portrait-like
   face standing in for a real team member — that rule is unchanged.
- **`.infographic` background is `var(--card)`, not `#fff`.** Hard-coding white
  punched a light slab into the dark canvas — the artifact `.img--card` was
  deleted for. The token resolves to white inside `.paper` and `#00152c`
  outside it, so one component serves both surfaces. Pass
  `class: "infographic--page"` outside articles.
- Generate these at `--quality=high` and **proof-read every one**. The first
  Google Ads render drew the literal word "vārds" inside an icon because the
  prompt said "a crossed-out word" — describe icons as shapes and state that
  they contain no letters.
- Don't add an infographic that restates the cells next to it. The
  consultations page lost its band and got nothing back, because section 01
  already answers "is this for me" in three cells.

## Whole-card links (5 Sep 2026)

Owner: *"make the whole cards in pakalpojumi and kursi clickable, urls not just
the links at the bottom of the cards"* — and the main page.

Done as the **stretched-link pattern in CSS only**: the card keeps ONE real
anchor, the existing "Uzzini vairāk", and that link's `::after` is absolutely
positioned over the whole card. No nested anchors, no JavaScript, no markup
change, and screen readers and search engines still see a single properly
labelled link rather than a div with a click handler.

Cards are selected with `:has()`, so nothing in the HTML moved; where `:has()`
is unsupported the bottom link simply keeps working. **This is only safe because
no card in these grids points at two different URLs** — that was verified before
writing the rule, and it is the thing to re-check before adding a second link
inside a cell. Text inside a stretched card is no longer selectable; that is the
accepted trade and not worth a JS workaround here.

`tools/_stretch-check.mjs` is not kept in the repo, but the check that matters
is: for every `.cell`/`.course-tile` with an `.arrow-link`, scroll it to centre
and confirm `document.elementFromPoint` at its middle resolves to that card's
own href. 15/15 pass across `/`, `/pakalpojumi/` and `/digitala-marketinga-kursi/`.

## Motion on inner pages (4 Sep 2026)

Owner: *"add cooler images and subtle animations to the course pages."* Done
by extending what already exists, not by adding a library:

- `main.js`'s reveal target list gained `.course-card, .instructor-card, .faq`.
  It also gained `.tick-list li`, so each bullet cascaded in on its own -
  **removed 9 Oct 2026**, owner: *"I dont like that bulleted texts are
  appearing one by one, doesnt look professional."* A list arrives with its
  section. Do not put list items back on the reveal list.
- `.page-hero` children rise in on load through a **CSS-only** `hero-rise`
  keyframe with `backwards` fill. No observer, so a page can never be left
  with an invisible headline if the script fails. It applies to every inner
  page, not just courses — one hero treatment, not two.
- `.cell-media img` scales to 1.045 on hover/focus-within. `.cell-media`
  already clips, so this stays a flat crop change: no shadow, no glow.
- All of it sits inside `@media (prefers-reduced-motion: no-preference)`.

Three new artwork slots: `google-ads-motivs` (bid columns over a query field),
`google-ads-konversijas-band` (thinning click lanes ending in one solid mark),
`seo-satura-struktura-band` (site architecture tree), `meta-kreativu-testi-band`
(9-up creative grid, one tile wins). **The Meta grid needed a second pass** —
the first render came back with a lighter background and a gradient-filled
tile. The prompt now states the background colour as edge-to-edge uniform and
forbids gradients, fades and partial opacity explicitly. Proof-read generated
artwork against the house style; the model drifts on "flat".

## Service page heroes are LIGHT — SUPERSEDED, see below (9 Sep 2026)

Owner: *"hero section is also too dark now; both before and next to generated
images. I think some contrast / lightness is needed here too to ease the
browsing."* The artwork had not fixed it, because the artwork is drawn on
`#020d1c` too - header dark, hero dark, picture dark, next section dark, with
no tonal step anywhere near the top of the page.

The six service heroes now carry `.paper` alongside `.page-hero`, so the page
reads white hero → dark → dark → white process section → dark → dark → band.
Two light zones, well separated, which is rhythm rather than stripes.

**The dark artwork on a light hero is the point, not a problem.** `.hero-media`
keeps an explicit `#020d1c` fill rather than `var(--canvas)`, so on white the
picture reads as a framed screen - a deliberate object - instead of a hole
punched in the page.

**Only service pages.** The homepage hero carries the drifting-dot SVG layer
that is built for a dark ground, and a blog post's dark hero is what separates
it from the white article beneath it. Course page heroes are still dark and
could go either way.

### The selector trap this exposed, and it will bite again

`.paper .page-hero .chip a { color: var(--link) }` did **nothing** here, and
the hero shipped a cyan chip link on white at **2.07:1** - the exact
combination the paper rules exist to ban.

The reason: `.paper .page-hero` is a DESCENDANT selector, and on these heroes
both classes sit on the SAME element. Every `.paper X` rule where X is a
descendant (`.paper .btn`, `.paper .panel`) keeps working; only the ones
naming `.page-hero` broke, silently, with no warning anywhere.

**Any `.paper .page-hero ...` rule needs its `.page-hero.paper ...` twin.**
Both forms are now written out, with a comment saying why.

Contrast measured on all six after the fix: h1 17.41:1, body 9.58:1, chip
label 5.20:1, chip link 6.88:1. Nothing under 4.5.

## The dark infographics are HTML + SVG now, not pictures (9 Sep 2026)

Owner: *"can you make the same style as for the pakalpojumi headers also for
these dark-infographics? same visual style; add animation and same background
as page, no frame?"*

All five `style: "dark-info"` rasters are gone, replaced by
`src/_includes/figures/*.njk`: **real HTML text plus one inline SVG diagram per
column**, no frame, page ground, animated with the same `--i` stagger as the
hero motifs.

**This fixes a documented defect rather than restyling one.** Those images had
Latvian baked into pixels, which meant: unreadable at ~9px on a phone (the
reason `main.js` force-opens the text version under 700px), a misspelling risk
no spellcheck could catch, invisible to search, and a re-render needed for a
one-word change. All four problems are gone because the words are now text.

**The hours come from `courseSessions`.** `kursi-tris-kanali` renders
`{{ km.hours }} stundas` rather than a drawn "3 stundas", so the figure cannot
drift from the price card the way a picture silently could.

`.figcols` layout notes, both found by measuring:

- **Every column carries the same `--figpad`.** Dropping it on the first column
  made that column's content box wider, so its SVG rendered 31px taller and its
  diagram and footer sat out of line. The grid is pulled left by the same
  amount instead, so column one still lines up with the heading.
- **Title and description both reserve two lines.** On a narrow column - the
  course pages put this beside a sticky sidebar - one title wraps and the
  others do not, which was another 33px of misalignment.

Verified across all five pages at 1360 / 900 / 390px: footer spread 0-5px, no
horizontal overflow.

**Pre-existing and untouched:** every page overflows 2px at 1024px from a
hidden `ul.dropdown` in the nav. Not caused by this work; confirmed on pages
without a figure.

**Rebuilt once, after a rejection worth recording.** The first version drew a
detailed thin-outline diagram per column. Owner: *"I dont like these at all...
they are not same style as the ones in the pakalpojumu header... make the
elements lighter; also for these maybe just create separate icon for each
thing being described."*

Two concrete faults. The hero motifs are **solid filled shapes**; those
diagrams were **2px strokes with `fill: none`**, so they were a different
drawing language sitting on the same page - the check is literal, the figures
now contain **zero `stroke=` attributes and 73 fills**. And a full diagram per
column competes with the text; one icon per item lets the column read as text
with a marker instead of a picture with a caption.

Icons are 96x96 viewBox at ~72px, in `#8ba3bd` / `#f2f5f8` with a small cyan
accent, exactly the hero palette.

**The rule is not "no strokes", it is "objects are filled".** A stroke is
correct when the thing being drawn IS a line: a flow connector, a tripod leg,
a phone bezel. It is wrong when a solid object is drawn as an outline, which
is what made the first figures read as a different language. Current state,
measured per page: `facebook-reklama` 1 (bezel), `seo-pakalpojumi` 2 (tree
connectors), `video-reklama` 3 (light stand), `ai-un-automatizacijas` 5 (flow
connectors), everything else 0. All legitimate lines; do not "fix" them.

`motifs/konsultacijas.njk` was redrawn for this: its calendar was an outlined
grid at 6 strokes to 8 fills, the one stroke-heavy motif of the six. It is
filled cells now, 0 strokes and 30 fills.

**The kursi hub has no figure, deliberately.** `kursi-tris-kanali` named the
same three courses that `course-catalog.njk` lists directly beneath it with
more detail, so it was pure duplication. Owner: *"for kursi, just remove these
as its exactly the same as below."* Removed, file deleted. A literal
heading-comparison misses this, because the catalog renders course names from
`courseSessions` rather than as static markup - compare what RENDERS, not what
is written in the page source.

**Three service pages got one on 10 Sep 2026, and two deliberately did not.**
Owner asked for figures on "the rest of pakalpojumi". Each page was checked
against the rule above first - a figure must say something the cells beside it
do not.

| page | figure | the gap it fills |
| --- | --- | --- |
| `/facebook-reklama/` | `meta-kas-izskir` | signal, genuinely different creatives, the learning phase - the blog's own shared editorial line, which the service page never stated |
| `/video-reklama/` | `video-kas-aptur` | first seconds, one message, text on screen. Section 01 raises "Video pazūd plūsmā" and nothing answered it |
| `/ai-un-automatizacijas/` | `automatizacijas-prieksnoteikumi` | what has to be true BEFORE automating. The page says what gets automated and what is not promised, never the preconditions |

**`/pakalpojumi/` and `/seo-pakalpojumi/` have none, on purpose.** The hub runs
services (6 cells) → process (4 steps) → the ladder (3 rungs); every angle a
three-item figure could take is already a section, and `ladder.njk` closes the
page. `/seo-pakalpojumi/` runs situation (3) → contents (6) → timelines (4) →
costs (3) → FAQ, and "Tehniskais SEO" and "Saturs" are literally two of its
cells, so the three-pillars framing would restate them. Adding one to either is
the `kursi-tris-kanali` mistake again. If a figure is ever wanted there, give
it a subject none of those sections covers - not a reshuffle of them.

**Still open, same class of problem:** `konsultacija-kad` sits immediately
after section 01 on `/marketinga-konsultacijas/`, and both answer "is this for
me" in three items. The wording differs (the section is situations, the figure
is triggers) so it is not literal duplication, but this note already records
the rule from 4 Sep: *"Don't add an infographic that restates the cells next to
it. The consultations page lost its band and got nothing back, because section
01 already answers 'is this for me' in three cells."* Owner's call. The closing note gets a hairline and its own
padding, or it reads as a runaway third sentence of the description.

## Blog posts have the same two-column header (9 Sep 2026)

Owner: *"I want all the blog posts to have the same style headers as the course
pages and service pages... Don't make them full size anymore... the heading is
on the left and on the right side there's this animation."*

`post.njk` no longer renders the cover as a full-bleed `page-hero--cover`
background. It uses `page-hero--media` like everything else: chip, headline and
meta on the left, an animated motif on the right, assembling on load.

**The motif is chosen by SUBJECT, not by category.** Categories are too coarse
here - `digitalais-marketings` alone holds SEO, e-mail, keyword research and
conversion tracking. `src/_data/postMotifs.json` maps each post to one of eight
motifs (`post-meta`, `post-google`, `post-seo`, `post-strategy`, `post-ai`,
`post-video`, `post-email`, `post-web`) with `strategy` as the fallback. All 42
posts are mapped explicitly; nothing currently falls back.

**The map is keyed on the PERMALINK slug, not the filename.** Several posts
deliberately differ - `google-reklama-2025.md` serves `/google-reklama/` -
because renaming the source file would orphan its cover image. The template
derives the key from `page.url`.

**`image:` front matter is untouched and must stay.** It still drives og:image
(a real JPEG, which an inline SVG cannot be) and the blog index cards. Verified
after the change: og:image present on posts, 40 covers still on `/blogs/`. Only
the hero stopped rendering it.

## Course pages have headers too, and in-page motifs animate on scroll (9 Sep 2026)

Owner: *"make headers for courses exactly in the same style and animations as
pakalpojumi headers"*, and separately *"for images like this through the page,
blend them into the page too by dissolving them into multiple elements; and
animate them when scrolled to to appear. also remove frame and put same
background as page."*

Five course motifs, same solid-fill language and `--i` stagger as the service
ones: `kurss-meta`, `kurss-google`, `kurss-seo`, `kurss-tiktok`, `kurss-hub`.
All five course pages now use `page-hero--media`. Zero strokes across the set.

**`.motif--scroll` rides the reveal observer that already exists** in
`main.js` - the parent picks up `.in` and the parts stagger from there. No
second observer.

**Correction, 10 Sep 2026: until that day NOTHING on the site carried
`.motif--scroll`.** The CSS existed, no element used it, so every in-page motif
ran the page-LOAD animation and had finished assembling before anyone scrolled
to it. Since 11 Sep it is on EVERY in-page motif: the tiles on `/` and
`/pakalpojumi/`, the course catalog tiles, and every band. Headers are the only
motifs that assemble on load. Three fixes came with it, each measured in
headless Chrome:

- **The hold is `.reveal:not(.in) .motif--scroll .m`, not a bare
  `.motif--scroll .m`.** The bare rule hid the drawing FOREVER wherever the
  observer never runs - JS off, or no IntersectionObserver - because `.in`
  never arrives. `.reveal` is only ever added by main.js, so without it
  nothing is held. Verified: with JS disabled every tile piece is at opacity 1.
- **A second selector covers the class ON the revealed element itself**
  (`.reveal.in.motif--scroll .m`). A `.media` band is its own reveal target,
  and a descendant selector can never match an element's own class - the band
  would never have animated in.
- **Fill mode is `backwards`** - it holds each piece's from-state through its
  own delay, and after `.in` the resting style is already opacity 1, so
  nothing needs holding afterwards. `both` was tried first and was WRONG: a
  forwards fill keeps the finished animation alive, the piece stays on a GPU
  layer, and hairlines in it resample differently from the page - measured
  4.6-5.6/255 along every grid line of the two square bands. The headers
  already used `backwards` and matched to 0.2/255, which is what gave it away.

Under `reduce` none of this applies (it sits inside the no-preference block and
main.js adds no `.reveal`), so the drawing is simply present.

## Motifs are TRACED from the original artwork, never redrawn (9 Sep 2026) — HISTORY: the tracer is retired, every motif is PIECES now (see below)

Owner, after I hand-drew replacements: *"you are not using the same images. I
asked you to repurpose existing headers - split them by pieces and animate, not
invent new. I like the old style so just use and animate it, take longer if
needed."*

So nothing under `src/_includes/motifs/` is drawn by hand. Every include is
produced by **`tools/trace-motif.mjs`** from the raster that was already on the
page: quantise to the house palette, find connected regions per colour, walk
each region's boundary, emit one `<g class="m">` per shape. The result IS the
original picture, made of parts that can animate.

`node tools/build-motifs.mjs` rebuilds the lot. **Blog posts trace their OWN
cover**, so every post keeps the picture it had.

### Four things that had to be got right, all found by measuring

- **Draw order is grey, then off-white, then cyan, largest first.** That is
  both correct z-order (a light bar sits ON its slab, and tracing the slab
  fills the hole underneath) and a natural build-up.
- **Boundaries stay rectilinear.** A curve fitter would round the very corners
  the square-geometry decision insists on.
- **RDP cannot run straight at a closed loop.** First and last point are the
  same, so distance is measured against a zero-length line and the ring
  collapses to two points - this silently emptied seven covers. Split the ring
  at its furthest vertex, simplify two open chains, rejoin.
- **Never simplify a thin shape.** A 1px grid line is entirely "within
  tolerance" and flattens to a zero-area sliver, which is how a calendar grid
  came out as broken dashes.

### The gate, and why pixel agreement alone is not one

**`tools/verify-motifs.mjs` decides what ships.** It renders each trace against
its raster and applies TWO tests, because agreement alone lies on a sparse
drawing: a cover that is 95% dark ground "matches" a trace that lost the
picture entirely. So it also compares **retained ink**. With only the first
test, 5 of 59 failed; with both, **16 did** - including `band-meta-targeting`,
which looked fine and kept 15% of its drawing.

### It is also lighter, which was not the point but is worth knowing

Gzipped, a traced motif is roughly **a sixth** of the raster it replaced, and
it costs no image request at all. Measured across six:

| | inline SVG, gzipped | raster |
| --- | --- | --- |
| six motifs | 12.7 KB | 80.9 KB |

SVG path data compresses very well and webp is already compressed, so the raw
file sizes are misleading - compare gzipped. Sixty-seven inline motifs render
across sixty-two pages with none blank and no page overflowing.

### Why the sixteen cannot be rescued, so nobody retries it

They are not slab compositions. `meta-targeting-band` is 96% dark ground with
thin anti-aliased line work; traced at full resolution with a low area
threshold it yields **248 fragments**, which is both meaningless to animate and
past the tool's own sanity guard. Lowering the threshold or raising the trace
resolution does not help, because the strokes are anti-aliased rather than
flat. This technique suits flat colour blocking and nothing else.

### The gate RUNS now, and a photograph is never traced at all (10 Sep 2026)

Owner, with two URLs: *"some animations like these dont animate until the end."*
Both were traces that finish on a picture which is not the artwork.

Two separate faults, and the second is the one worth remembering.

**1. The gate only reported.** `verify-motifs.mjs` measured every trace and
printed "(keeps X.webp)" beside the failures - but nothing acted on it, and
`build-motifs.mjs` went on mapping every trace that did not throw, so all nine
shipped. It also read `/tmp/motif-pairs.json`, a file no committed tool wrote.
The decision now lives where the map is written: build-motifs rasterises each
trace with **sharp** (no headless Chrome, so the gate cannot be skipped by
forgetting a second command), applies the same two tests at the same
thresholds, and a post that fails is left out of `postMotifs.json` entirely -
`post.njk`'s `{% elif image %}` then renders the cover as a picture. The sharp
numbers match the Chrome ones to two decimals, so the metric transferred
cleanly.

**2. A frame-global test cannot see a small subject being destroyed.** This is
the part that will catch someone out again. `vai-manam-biznesam-...` scored
**diff 0.27%, ink kept 1.01** - very nearly perfect - with the standing figure
in it reduced to a smear of specks. The figure is a tiny share of the frame;
the wide band and the cyan branch carry nearly all the ink, so losing the
person entirely moves neither number. **Do not answer this by tightening the
thresholds** - at any setting that catches it, half the good traces die too.

So photographic covers are decided from the SOURCE, not the score:
`build-motifs.mjs` skips any cover whose manifest prompt says *photograph*, and
five posts keep their raster on that rule alone
(`digitala-marketinga-agentura-izaugsmei`, `maksligais-intelekts-marketinga`,
`marketinga-macibas`, `tiktok-reklamas-klientu-piesaistisanai`,
`vai-manam-biznesam-nepieciesams-socialo-tiklu-marketings`). Continuous tone
cannot survive quantisation to three flat colours; there is no threshold that
makes it survive.

**SUPERSEDED THE SAME DAY — the gate REPORTS, it no longer excludes.** Shown
three of the resulting stills, the owner: *"wait, revert, why are the headers
not animated any more?"* and then *"well it was better than just plain image
that's there now."* So the trade is settled in the other direction: **a rough
assembly beats a still.** `build-motifs.mjs` traces and maps every post,
photographic covers included, and prints the two lists at the end instead of
acting on them — which covers are photographic, and which lost artwork with
their diff and ink-kept scores. **All 42 posts animate; nothing falls back.**

Everything measured above is still true and still worth reading — it is the
reason the report exists. Put the `continue` back in `photographic()` to
return photographs to stills; it is commented in place.

### Tiles: when the trace loses the picture (10 Sep 2026, same day again) — SUPERSEDED by PIECES, below

Reversing the gate shipped every trace — and six of them assembled into a
FRAGMENT. Owner, pointing at the AI article: *"this is not animated"*, then
*"the other images are still not animating! go through all of them."* It was
animating; it was building a grey face and two dots, because the whole cyan
network had been lost. Checked all 41 side by side, cover against final frame:
the failures were exactly the line-and-dot artwork — `maksligais-intelekts-
marketinga` (network gone), `socialie-tikli` (mesh and arcs gone),
`marketinga-plans` (grid and chart gone), `marketinga-agentura-uzlabo-
pardosanu` (dot cloud gone), `epasta_marketings` (fan became one wedge),
`digitala-marketinga-tendences` (rising curve gone). Thin anti-aliased lines
and dot fields do not survive quantisation — the limit this file already
recorded for the rejected bands.

**So `build-motifs.mjs` assembles those covers from their OWN pixels.** When a
trace keeps under **0.8 of the ink**, the include is rewritten as square
128px tiles of the real cover — each tile a clipped copy of one `<image>`,
rising into place in a bottom-left to top-right sweep — so it ends on the
COMPLETE artwork, because it is the artwork. Seven posts get tiles (the six
above plus `digitala-marketinga-agentura-izaugsmei`, whose rings were lost).
Same `<g class="m">` parts, same stagger CSS, same file path, so `post.njk` and
the map did not change. Verified frame by frame at 2x: every final frame is
the cover, no rectangle, no seams.

- **Ink kept is the test, not diff.** Three traces flag `diff > 3%` with ink
  kept ~1.0 (`5-visizplatitakas-...`, `atslegvardu-izpete`,
  `instagram-reels-marketingam`) and look right — many small shapes a pixel
  off. They stay traces; the report lists them as "loose fit, check by eye".
- **Tiles need the cover's ground matched to `#020d1c`** (`tools/match-
  ground.mjs`, ceiling raised to 0.995 for sparse covers). Then only tiles
  holding artwork are emitted and the picture materialises out of the page.
  Emission uses a 12/255 tolerance, not equality — the q90 re-encode leaves
  1-3/255 of ringing that flagged all 96 tiles. Unmatched, every tile is
  emitted (complete, never holed) and the build prints a WARNING naming the
  file to match. Covers with house-style grain still emit all 96; those tiles
  are canvas plus faint grain and are invisible.
- **Tiles rise without scaling** (`.motif.motif--tiles .m { animation-name:
  tile-in }`): a clipped `<image>`'s fill-box is the WHOLE picture, so a scale
  would pivot every tile on the picture's centre.
- **`--i` is normalised to 0-20** whatever the tile count, so a tile motif
  takes as long as a 20-part trace (~2s) instead of growing with the picture.
- **`imgBust` stamps `href="/img/…"` as well as `src`** — the tiles take their
  picture from an SVG `<image href>`, which the transform used to skip, so a
  redrawn cover would have stayed cached for a year inside the tiles.

Checked on the page rather than by score, because the scores mislead here:
`tiktok-reklamas-klientu-piesaistisanai` traces to three shapes and still reads
correctly, since the figure survives as negative space punched in the cyan bar;
`digitala-marketinga-agentura-izaugsmei`, a true cut-out photograph, comes back
as a flat-poster reading of the coat and the cyan disc — rougher than the
photo, unmistakably the same picture. **Screenshot a hero AFTER its stagger
finishes**: 21 parts take about 2s (`0.46s + i x 0.075s`), and a capture taken
straight after navigation shows an empty hero and looks like a broken motif.

`band-meta-targeting`, `band-smm-orbit` and `band-smm-cadence` were dropped
from the PAGES list at the same time. Their pages went back to rasters on
9 Sep and nothing includes them, so tracing them again produced three files no
template referenced and three warnings a reader had to learn to ignore.

### PIECES — every post header is its own cover, split by its own objects (10 Sep 2026)

Owner, after trace → still → trace → tiles in one day: *"so how do we fix it?
We went from this to static image back to this state. Can we make it fuller so
full picture is rendered piece by piece?"* **This is the current mechanism for
all 42 posts.** Traces remain for the page motifs only, which are flat colour
blocking and trace exactly.

**What it is.** `pieces()` in `tools/build-motifs.mjs` splits the cover the way
the tracer does - by colour class, then by connected region, masses first and
the cyan accent last - but fills every piece with the **real pixels** of the
cover: each piece is a clipped copy of one `<image>`. A photograph stays a
photograph, a hairline stays a hairline, a dot field stays a dot field. And
because every pixel that is not ground belongs to exactly one piece, **the last
frame IS the cover** - nothing approximated, nothing dropped. The tracer's two
failure modes (quantising continuous tone, discarding regions under a minimum
area) are gone by construction, which is why no score or threshold is needed.

**Rules that each came from a measured failure:**

- **Ground = within 12/255 of `#020d1c`**, match-ground's own tolerance, so on
  a matched cover everything outside the pieces is byte-for-byte the page
  canvas. **Every post cover is ground-matched now** (24 more on 10 Sep).
  The old "corners within 6/255 = matched" test was too loose: seven covers
  passed it with **0%** of their ground actually on the canvas. Measure the mean
  offset of the ground population, not the corners.
- **The build reassembles the pieces with sharp and FAILS** if any 32px block
  differs from the cover by more than 3/255, naming the file to ground-match.
  It caught the loose-corner covers on the first run. Current worst: 0.9/255.
- **Clips reach one cell past their piece** - into ground, and into pieces
  drawn earlier, never into a later one. Drawn tight, an anti-aliased clip edge
  took coverage from the pixels it crossed: a white hairline along a piece's
  edge rendered visibly thinner, and touching pieces left faint seams. With the
  margin every clip edge lands on identical pixels already on screen.
  Verified in Chrome against one unclipped `<image>` in the SAME svg (so only
  the clipping varies): average worst block 0.5/255 at 1x and 2x.
- **Cyan is decided by chroma relative to brightness**, `(b-r) > 0.6b` and
  `(g-r) > 0.5g`. Nearest-colour, and then a fixed RGB difference, both filed
  the dim anti-aliased edge of a cyan line as grey, so a faint outline of every
  cyan element arrived with the grey masses before the accent itself.
- **A sparse region spanning the frame is split** (under 35% of its box, over
  3% of the frame) - a dot field or a grid is ONE connected region and would
  arrive in a single step. The cut goes where the cells **balance** (each side
  keeps a quarter), through the emptiest gap there; cutting at the middle of
  the box left one side empty whenever the art crowded into a corner, and
  `marketinga-plans` assembled in 3 steps. Solid objects are never split.
- **Each piece settles around its OWN centre**: inline `transform-origin` in
  user units plus `.motif.motif--pieces .m { transform-box: view-box }`. A
  clipped `<image>`'s fill-box is the whole picture, so the traces'
  `fill-box` + `center` would pivot every piece on the picture's middle.
- `--i` is capped to 0-20, so 24 pieces take as long as a 20-part motif (~2s).

**The cover is preloaded on post pages** (`base.njk`, `layout == "post.njk"`),
because it is now the first thing the hero needs. `imgBust` stamps the preload,
the `<image href>` and the blog card with the same `?v=`, so it is one fetch -
and usually a cache hit, since the reader arrived from the blog index card.

**Measure a hero in Chrome against the SVG, not against an `<img>`.** The
first comparison put the pieces 11-25/255 off the cover; the same comparison
against a plain `<img>` at the same size showed the same numbers, because an
SVG `<image>` and an `<img>` resample at a different sub-pixel phase. Only an
unclipped `<image>` inside the same svg isolates the clipping.

**The service pages are pieces too (10 Sep 2026).** Owner: *"also do the same
for pakalpojumi for consistency; what we display in pakalpojumi single page
also put on pakalpojumi overall page."* Ten page motifs moved from trace to
pieces - the six service heroes (`pakalpojumi`, `meta`, `seo`, `video`, `ai`,
`konsultacijas`), the three service bands, and `kurss-hub`, because the hub
shows it as its sixth tile. The AI hero was 38 traced shapes taking 3.2s to
assemble; as capped pieces it is 24 in ~2s.

**Every tile on `/pakalpojumi/` shows the header of the page it links to** -
`<figure class="cell-media cell-media--motif motif--scroll">` around the SAME
include the service page uses, assembling when scrolled to. They used to show
unrelated band artwork: the Facebook tile had concentric rings while its page
showed a phone, and the SEO tile had the SEO *course* motif. Keep them in
step: a new service page gets its header include in its hub tile, not a
picture of its own. **The homepage's three tiles follow the same rule since
11 Sep**, and so does the catalog's "Visi kursi" tile (the courses hub header).

**The ten page-motif sources were NOT ground-matched,** despite the 9 Sep note
above saying the six heroes were: measured, 0% of their ground sat on the
canvas (mean offset 2.4-6.1/255). The pieces gate would have refused them.
All ten are matched now.

**Clips reach past the picture's own edge.** The pieces grid is padded by one
ground cell all round. A clip edge lying exactly ON the image edge
anti-aliases a pixel the image edge already anti-aliases, so wherever artwork
is cropped by the frame - the house style does that deliberately - the last
row rendered up to 24/255 dimmer (the clapperboard on `/video-reklama/`). The
same fix took the worst blog-header block from 3.7 to 0.9/255.

**Checked in headless Chrome, all of it:** each hub tile shows its own
service's header, every tile piece stays at opacity 0 until its card is
revealed and then runs the scroll animation, every hero, band and tile
finishes within 3/255 of an unclipped image in the same svg, JS off shows
everything, reduced motion shows everything with nothing animating.
**When testing a scroll motif, wait for `.in` before freezing animations** - the
first pass froze them before the observer fired, photographed held-invisible
pieces and reported 117-246/255 "errors" that were never there.

### ONE SYSTEM (11 Sep 2026)

Owner: *"yes, one system"*. **Every motif on the site is pieces now** - 19 page
motifs and 42 post headers, one builder, one CSS path. The tracer
(`tools/trace-motif.mjs`) and its checker (`tools/verify-motifs.mjs`) are
deleted, and with them the fidelity score, the photographic list and the
`/tmp/motif-pairs.json` handoff: pieces reproduce the picture by construction,
so there is nothing left to score. The four course heroes and
`band-services-module` moved over, and **nine pieces of house artwork that were
still plain `<img>` on live pages became motifs** - the three homepage tiles
(now the service headers), `band-meta-targeting` and `band-brew-scale` on
`/facebook-reklama/`, `band-smm-orbit` on `/marketinga-konsultacijas/`,
`band-smm-cadence` on `/digitala-marketinga-kursi/`, and the catalog's "Visi
kursi" tile. The line-art bands the tracer could never keep (248 fragments,
15% ink) come back exact.

**Deliberately NOT converted:** the three retired no-index pages
(`/produkti/`, `/bezmaksas-e-gramata/`, `/socialo-mediju-marketings/`) keep
their rasters - frozen on purpose. Blog index and category cards stay plain
`<img>` thumbnails; forty inline motifs on one index page would be heavy for
no gain. In-article infographics are the paper style with baked-in text, a
different thing entirely.

- `npm run motifs` rebuilds every motif (`--posts-only` / `--pages-only`).
- **`npm run test:motifs`** drives every built page carrying a motif in
  headless Chrome - found from `_site`, so a new page is covered without
  touching the test: header pieces animate on load (desktop and phone),
  in-page pieces stay hidden until scrolled to, every motif ends within
  4/255 of an unclipped copy of its picture in the same svg, ids unique, and
  JS-off / reduced-motion both show everything. `BASE=https://marketingaskola.lv`
  runs it against production. **54 pages, 85 motifs, 301 checks, all passing
  on 11 Sep.** It needs `npm run serve` (or the preview) running first; a
  crash inside `page.evaluate` usually means the server died mid-run.

`post.njk`'s `{% elif image %}` fallback still exists for a post missing from
the map.

## Homepage header and the tempo knob (14 Sep 2026)

**The hero artwork described here is SUPERSEDED (9 Oct 2026): the homepage
hero is the reel - see "The homepage hero is real work" below.** The tempo
knob and the layout traps in this section all still hold; `motifs/sakums.njk`
is kept but no longer included anywhere.

Owner: *"design main page header as a svg animation that appears in intervals
like the rest of the pages; agency appropriate? and make all of the animations
animate slightly slower"*, then *"retire the dots"*.

**The homepage hero is a pieces motif like every other header.**
`motifs/sakums.njk`, built from `hero-sakums.webp`. **Redrawn richer on 14 Sep
2026** (owner: *"make the header 1st page image more interesting and complex
as that is the first image they see"*): a phone showing a feed ad whose cyan
button is wired to a results dashboard - metric tiles, bars rising under a
stepped line with a cyan cap on the tallest, a results table - plus a funnel
card and an audience grid. It was picked from five renders: three concepts,
then two re-rolls of the dashboard. Every first render drew the phone with
rounded corners and one blurred a grid, so the prompt now spells out a plain
rectangle and "no blur, no soft focus". 24 pieces (the stagger cap), 0.37%
cyan, ink 21.4% by the 0.20-luminance count - the dark slate panels sit just
under that threshold, so the frame reads fuller than the number says. Inline
markup went from 3.6 KB to 13.6 KB. The three stats
moved out of the right column into a `.hero-stats` ledger row under the headline.

- **`.hero-grid:has(> .hero-media)` has to stay inside `min-width: 981px`.**
  `:has()` adds its argument's specificity, so unscoped it beat the 980px
  one-column rule, and a 460px track with no content takes free space before a
  `1fr` track gets any: on phones the copy column collapsed to a sliver and the
  hero ran about 1 230px tall. `test:mobile` did not catch it - nothing
  overflowed, the text just wrapped narrow. Same trap as the article grid's rail.
- **Phones get no artwork** (`display: none` under 980px), so the logo strip
  still reaches the first screen: 776px at 390x844, against 807px on production
  before the change (the stats lost their panel padding). Production is the
  cheapest "before" to measure against.
- **The heading sits where every other page heading sits.** `.sec--hero` top
  padding is `.page-hero`'s `clamp(56px, 6.5vw, 92px)`; it was
  `clamp(96px, 12vw, 168px)`. Owner: too much empty space above the heading.
  Phones keep their own value in the 980px block.
- **The `.hero-grid .stat*` mobile rules are selector lists** with `.hero-stats`,
  so any other page still using `.hero-grid` with a panel keeps its layout.

**`--motion` on `:root` is the one tempo knob** - 1 is the original timing, 1.3
since this change. Every entrance and ambient timing multiplies by it: header and
scroll motif assembly, the hero rise, scroll reveals and their clip-wipe, eyebrow
ticks, the h1 full-stop pop, step numerals, stat rules, the hero drift and both
marquees. `main.js` reads the same variable for the reveal stagger and the counter
duration. **Hover, focus and dropdown transitions are deliberately NOT on it**:
slowed UI feedback reads as lag, not calm. To change the feel sitewide, change
that one number.

Two consequences in `tools/test-motifs.mjs`, both fixed:
- the JS-off check waited a fixed 3 s, and at 1.3 the last header pieces were
  still fading in; it now polls until no `motif-in` animation is running - from
  Node, because page timers do not run with JavaScript disabled;
- the phone header check skips a header that is not rendered, because a
  `display: none` element runs no animations and would count as a failure.

**Screenshot trap, hit while checking this:** a puppeteer screenshot with a `clip`
taller than the viewport showed an EMPTY artwork column, while a viewport-sized
shot of the same page had every piece at opacity 1 and 30% of that box drawn.
Take viewport-sized shots of animated heroes, or finish the animations first.

## Hero motifs are inline SVG that assemble part by part (9 Sep 2026)

Owner: *"can we make them as svgs or similar, break the image into elements and
animate them so they appear one after another, finishing in the full image?"*
Done, and it retires two problems rather than adding a feature.

`src/_includes/motifs/*.njk` holds five hand-authored SVGs — `meta`, `seo`,
`ai`, `konsultacijas`, `pakalpojumi` — included INLINE, because CSS can only
reach the parts when the markup is in the document. Each drawable is a
`<g class="m" style="--i:N">`, and the delay is
`calc(0.46s + var(--i) * 0.075s)`, so a motif can carry any number of parts
without touching CSS.

**`transform-box: fill-box` is required on those groups.** Without it the scale
pivots on the SVG user-space origin and every shape flies in from the corner
instead of settling in place.

**What this removed.** No ground to match, because there is no background rect —
the canvas shows through, so `npm run ground` is no longer needed for these and
`tools/match-ground.mjs` now takes explicit paths for whatever raster motifs
remain. No ink-density target either; that rule still governs raster motifs but
an SVG's weight is set by the drawing. And 100 KB of hero rasters became 20 KB
of markup, crisp at any size.

The six raster `hero-*.webp` files and their manifest slots are deleted. Git
has them if a motif ever needs to go back to raster.

## /video-reklama/ actors: cyan rings, not grey squares (9 Sep 2026) — HISTORY: the actors section was removed 11 Oct 2026

**Five actors since 9 Oct 2026: Monta Kārkliņa was removed (owner).** Five
cards in a three-column hairline grid leave one empty slot, which used to show
the grid's own line-coloured background as a grey block; the generic filler in
"v7 alive" covers it. Her photo file stays in `src/img/2023/11/`, unreferenced,
so it no longer ships.

Owner: *"they were already cuts with cyan rings; now it's just greyed
squares."* The complaint was about the **Aktieri section**, not the hero.

`.img--actor img` carried `filter: grayscale(1)` plus `background: var(--card)`
and a border, so five transparent cutouts drawn inside a cyan ring were
rendered as grey squares in boxes — throwing away the exact thing the assets
were made with. Now: no filter, no background, no border, `object-fit:
contain`. **Never put grayscale back here.** It is the same mistake as fading
logos with opacity, which this stylesheet already forbids.

**I misread this once and should not again.** I first moved the portraits INTO
the hero and replaced the motif, which was the opposite of the ask. Owner:
*"I asked for the video page the actors images to be used BELOW, replacing
current grey actors. Take back the header image and add the animation."* The
hero uses `motifs/video.njk` like the other five service pages; the portraits
belong in the Aktieri section and nowhere else.

`.hero-media--faces` and `@keyframes face-pop` are gone with it.

## No white slabs: the band and the tick (9 Sep 2026)

Owner, after seeing both: *"I'm not entirely a fan of entirely white sections
in the middle of the articles or pages as well. Fix those, maybe with different
accents or different kinds of solutions, so we can make it more interesting
without making it completely white."*

So `.paper` is off the service pages entirely — heroes and process sections
both. Two replacements, and they are the SAME device at two scales, which is
the point:

**`.sec--band`** is the process section: `--card` ground with a hairline top
and bottom. That is exactly `.cta-band`'s treatment, already in the system.
**The hairlines do the work, not the fill** — `--card` against `--canvas` is
1.06:1 on its own, so removing the borders removes the section.

**The tick** is a 24x3px cyan mark sitting on a rule that already existed. It
now appears in three places, deliberately: the indexed eyebrows, each step
inside a band, and each in-article `h2`. One accent meaning "a new section
starts here", at three scales. When a step gets the tick, its numeral drops
the cyan square it used to carry — two cyan marks per step is one too many.

**Why the articles were not un-whited.** The white reading surface there is
the owner's own earlier decision (*"keep white background for the blog
posts"*), and the in-article infographics are white-on-white on purpose —
`.infographic` takes `--canvas` precisely because a tinted panel draws a
visible rim around a pure-white collage. So the long flat white run is broken
with an accent per section rather than with a second surface. On paper cyan is
decorative only, which a tick is; the heading stays `--heading` and links stay
`--link`.

**What this supersedes.** The white hero, tried and reverted the same day, and
the `.paper` process section, replaced here. Do not reintroduce a full-width
white block on a dark page — it has now been rejected twice, once for the hero
and once for the mid-page section.

## Hero artwork is FRAMELESS — ground-matching now only for rasters (9 Sep 2026)

Owner: *"would it look better without the frame and same background as section
background, so the images would blend in the section instead of sitting as
separate elements. and maybe we can animate them too."* Yes to both.

`.hero-media` has no border and no fill. The artwork is generated on `#020d1c`,
so with the frame gone it reads as drawn on the page rather than as a picture
placed on it.

**A frameless motif needs its ground to be EXACTLY `#020d1c`, not close.**
Measured at the rendered image edge, the six were 3-6/255 off the canvas, and
on a large flat dark field that is enough to show a faint rectangle. The model
returns a different near-miss every roll however firmly the prompt states the
hex, so arguing with it is a waste.

`npm run ground` (`tools/match-ground.mjs`) fixes it deterministically: every
pixel already within 12/255 of the canvas is snapped to exactly `#020d1c`,
which catches the ground and the thin separations between shapes and touches
nothing else. Verified: ink coverage is identical to 0.1% before and after on
all six, so no drawing was altered, and the rendered edge delta went from 3-6
to **0.0/255 on all six**. It refuses to write when the matched share falls
outside 15-95%, because that means the tolerance is wrong for the image rather
than the image being wrong. Same reasoning as `npm run whiten`, which does this
for the white paper ground. **Run it after regenerating any hero slot.**

### Motion

The figure joins the hero cascade that already existed rather than introducing
a new device: `hero-rise` at a 0.42s delay, landing after the CTA, so the hero
assembles in reading order. It rises 22px rather than the text's 14px, because
the same distance on a 460px block reads as no movement.

Then `hero-drift`, 6px over 9s, infinite. That is the drifting-dot vocabulary
the owner already approved, kept below the threshold where motion reads as an
effect. **The entrance is on the FIGURE and the drift is on the IMG**, because
two animations on one element fight over `transform`.

Both sit inside `prefers-reduced-motion: no-preference`. Verified under
`reduce`: both animation names resolve to `none` and the figure's opacity is
1 — worth checking explicitly, because `backwards` fill on a cancelled
animation is exactly how an element ends up stuck invisible.

## Ground-matching is scoped by FRAMELESS, not by "is it a raster" (10 Sep 2026)

`.hero-media` is `border: 0; background: none` — **the only frameless RASTER
context in the stylesheet.** (Corrected 3 Oct 2026: it is not the only
frameless context. `.media--motif` and `.cell-media--motif` also set
`background: none`, and a pieces SVG paints no ground of its own, so the
section colour shows between the pieces. That is why a banded section may
never contain a motif.) Everywhere else artwork appears carries a
hairline: `.media` (`--wide/--square/--portrait`), `.cell-media`,
`.post-card > a:first-child`, `.infographic`. A ground 3-6/255 off the canvas
is invisible inside a border, so none of those need matching, and leaving them
alone is the rule rather than an exception to it.

That answers "should ALL raster fallbacks be ground-matched, or none" —
**neither: whatever renders in `.hero-media`.** The rejected page motifs are
not in it. The three bands that went back to their rasters render in
`.cell-media` and `.media--wide`, both bordered, so they are already correct
and matching them would buy nothing.

Measured across the built site, exactly one raster renders frameless:
`cover-epasta_marketings.webp` on `/epasta_marketings/`. Ground-matched — the
corner delta went 5 → **0.0/255**, sampled off the rendered `<img>` in the
browser against a page canvas of `rgb(2,13,28)`; ink is identical at 13.12%, so
no drawing moved, and the file got 4.9% smaller. `npm run derived` picks the
stale og twin up on its own (it compares mtimes, no `--force`), and rewrites
only that twin — the other 47 re-encode byte-identical.

**`match-ground.mjs`'s ceiling was 95%, which refused sparse blog covers**
(4 of 9 at 95.6-98.7% matched, `cover-socialie-tikli` among them) — the band
was calibrated for hero motifs at 55-65% ground. Raised to **99.5%** the same
day, when the tile motifs needed six covers matched; ink was checked before
and after on all six and moved by at most 0.02%. It still prints `SKIP` and
**still exits 0** on a refusal, so read the per-file lines, never the exit
code.

**The rewrite is a lossy q80 -> q90 re-encode and moves sizes both ways** —
across those nine, -25% on a sparse drawing but **+16.6%** on a photographic
one. Cheap on a single flat motif, worth thinking about in bulk.

### The underscore trap in build-motifs (fixed 10 Sep 2026)

`build-motifs.mjs` read the cover out of front matter with
`/^image:\s*"\/img\/gen\/([a-z0-9-]+)\.webp"/` — **no underscore in the
character class.** `epasta_marketings` is the one post whose cover carries one,
so it was silently skipped as `no generated cover`, never got a motif, and was
the site's only still hero — which is why the frameless raster set was not
empty. The class is `[a-z0-9_-]+` now.

It was deliberately left broken for one commit, while the gate still excluded:
that cover scores `diff 10.02%, ink kept 0.24`, so fixing the regex then would
have shipped a motif that lost three quarters of its artwork. Once the owner
chose rough assemblies over stills that reason evaporated, and it went in.

**Its cover is still ground-matched and that is not wasted.** `post.njk` falls
back to `{% elif image %}` whenever a slug is missing from the map, so the
raster is one deleted mapping away from being on screen again.

Two smaller things found alongside it: `imagery.json` calls that slot
`cover-epasta-marketings` (hyphen) while the post's front matter points at the
underscore name, so both files sit in `src/img/gen/` and the hyphen one is
unreferenced; and **`npm run motifs` used to rewrite `postMotifs.json` from
whatever posts are on disk**, so running it in a worktree that cannot see the
untracked draft silently dropped that post's mapping. It MERGES over the
existing map now, which is what makes it safe to run from a worktree at all —
do not turn that back into a plain replace.

## A dark motif needs ~35-45% ink — applies to RASTER motifs only (9 Sep 2026)

Owner: *"hero section is also too dark now; both before and next to generated
images."* Then, on the obvious fix: *"no, simply white hero doesnt work.
rething that."* Both correct. What follows is the measured answer, so nobody
argues this one by eye again.

**A white hero was tried and rejected.** It reverted the same day. The header
directly above is dark and carries white logo artwork, so a white band
starting immediately beneath it reads as two unrelated slabs rather than one
page, and it gives away the thing that makes the site look like itself.

**Stepping the background does not work either, and the numbers say why.**
Hero on `--card` and the artwork panel on `--well` give contrast ratios of
**1.06** and **1.15** against `--canvas`. That is invisible.

**PARTLY SUPERSEDED 3 Oct 2026.** The two values above are indeed invisible,
but the conclusion drawn from them - that the palette has no usable mid-tone,
so never try a lighter section again - was too broad. `#0e2743` measures
**1.29:1** against the canvas and reads clearly across a full-width section.
What was missing was a big enough step, not room in the palette. The hero is
still the wrong place for it, because its motif is frameless.

**The darkness was the artwork being empty.** Measured as the share of pixels
above 0.20 relative luminance:

| Slot | Before | After |
| --- | --- | --- |
| `hero-video-reklama` | 38.0% | 38.0%, untouched, already right |
| `hero-pakalpojumi` | 37.7% | 37.7%, untouched, already right |
| `hero-seo-pakalpojumi` | 18.7% | 53.6% |
| `hero-meta-reklama` | 14.5% | 41.8% |
| `hero-konsultacijas` | 9.2% | 36.8% |
| `hero-ai-automatizacijas` | 8.1% | 25.2% |

**Line-and-bar subjects resist this and need different wording.** SEO and
automation are diagrams, so their mass is in strokes rather than solids, and
the first rebalanced pass moved them only to 21.0% and 20.3% while the
object-based slots hit 37-42% straight away. Saying *"a SOLID slab, a filled
rectangle, not an outline"*, with explicit sizes (*"each bar about a twelfth
of the frame height"*), is what moved them. Automation still sits at 25.2%,
which was accepted: the composition is dense where it matters and pushing
further risks the 74% overshoot again.

Four of six were 82-92% empty near-black. The two that read fine were the two
near 38%. **Target 35-45%.** Below ~20% a motif reads as a dark hole with a
small object floating in it, however good the object is.

**The overshoot is as easy to hit as the undershoot.** A prompt saying "FILL
the frame", "run right up to the edges", "cropped on more than one side"
produced **73.9%**: a close-up so tight the phone became abstract grey blocks,
and it brought back rounded corners, which the square-geometry decision
forbids. The working language is a *mid-shot*: objects drawn large but WHOLE
and readable, at most one lightly clipped by one edge, a modest dark margin
around the group, and an explicit "every corner is square".

**How to check, rather than squinting:** count pixels above 0.20 luminance
with sharp and compare against the table. `npm run images --only=<id> --force`
regenerates one slot. Existing approved motifs sit at 15-18%, which is why the
whole set has always felt dark; raise them if they are ever redrawn.

## Service heroes carry artwork now (9 Sep 2026)

Owner: *"for each service, in the hero section there should be a cool image...
just to showcase what the service actually is in that picture. With the same
kind of colors, but maybe just actual things, not people or logos."*

`.page-hero--media` puts a `.hero-grid2` two-column grid inside the hero: copy
left, `<figure class="hero-media">` right, collapsing to one column under
980px. **Source order is text first on purpose** - on a phone the image falls
below the headline and the CTA instead of pushing them off the first screen,
the same reasoning as the 3 Sep homepage hero work. Measured at 390x844: the
CTA stays above the fold and the artwork starts at 702px.

`.hero-media` takes `--canvas`, not `--card`. The artwork is generated ON
`#020d1c`, so a card-coloured box behind it draws a visible rectangle around a
picture that otherwise blends into the page.

Six new slots, all `default` style: `hero-meta-reklama`,
`hero-seo-pakalpojumi`, `hero-video-reklama`, `hero-ai-automatizacijas`,
`hero-konsultacijas`, `hero-pakalpojumi`.

**Two extra constraints in these prompts, both from the owner's wording.**
Objects only - the STYLE_SUFFIX still permits "a human silhouette", and these
slots explicitly forbid people, hands, faces and logos on top of it. And the
cyan budget is restated inside the prompt, because the model does not know it:
*"no more than about five percent of the frame, never fill a large shape with
cyan."*

**That second rule was learned by getting it wrong.** The first
`hero-meta-reklama` render put a huge solid cyan rectangle inside the phone as
the ad image, because the prompt literally asked for one. It was the
background-wash use the cyan budget exists to forbid. The fix is to make the
big shape cool grey and let cyan land only on the small call-to-action pill.
`hero-konsultacijas` failed differently on its first render: a large off-white
sheet, the light-slab artifact `.img--card` was deleted for, plus a
bottom-cropped composition. Both were regenerated with corrected prompts.
**Proof-read every one of these against the cyan budget specifically** - a
prompt that names a large cyan element will get you a large cyan element.

### Artwork and placement

Three new `default`-style slots (`hero-liaa-eksports`,
`hero-eksporta-materiali`, `hero-eksporta-partneri`), ground-matched and built
as pieces like everything else. The pillar's artwork is three quote documents
with one marked, which is the cenu aptauja in one picture. `/pakalpojumi/`
gained a seventh tile using `.cell--wide`, showing the pillar's own header per
the hub-tile rule.

### Two corrections the owner made on day one (12 Sep 2026)

**"var atgriezties atpakaļ" was a pleonasm** - *atgriezties* already carries
"back" - and it also made the costs return themselves. Owner: *"doesnt sounds
grammatically correct"*. The line is **"{rate}% no eksporta mārketinga
izmaksām var atgūt"** on the pillar h1 and in the popup. `atgūt` is the normal
word for recovering money and keeps the claim conditional, which rule 2 needs.

**Run `npm run lv:review` on new Latvian pages BEFORE shipping them.** It
reported 47 findings across these three; about fifteen were real, and one was
a grammar error repeated in five places: **`lai ... paliek` should be
`lai ... būtu`** (a purpose clause takes the conditional). Also fixed:
"Lēmums paliek LIAA" -> "...LIAA ziņā", "kontaktpersonas lomu" -> "amatu",
"Termiņš, X, sākas no" -> "Termiņu, X, skaita no", "iet pie partneriem" ->
"uzrunāt partnerus". **Deliberately NOT taken: "var tikt atmaksāti" ->
"var atmaksāt"** - the passive is load-bearing here, because the active voice
would name someone as paying. The tool cannot see a compliance rule.

**The sagatave is TWO pages and the tool now fails if it is not.** The first
version silently ran to four, with a near-empty page and a section stranded at
the foot of another; owner: *"no empty / almost empty pages + no sections that
start at the very bottom of page"*. `liaa-sagatave.mjs` counts `/Type /Page`
in the output and exits 1 on anything but two, so a copy edit that no longer
fits fails loudly instead of spilling. `h2 { break-after: avoid }` and
`.block { break-inside: avoid }` are what keep a heading off the foot of a
page. To see it rather than guess: `npm run sagatave -- --png=<dir>` - see below.

The document is on the paper palette from the stylesheet (`--heading` #0b1b2b,
`--body` #33475b, `--muted` #5a6f84) with the **indexed eyebrow** as its
section head: cyan tick, cyan index, label, hairline to the edge. **Cyan is
decorative only on paper** - it is never a word of text in here.

**Puppeteer ignores `@page` margins unless told not to (13 Sep 2026).** Owner:
*"make it standard a4 size, no? and also theres no margins at all on the
sides."* The page WAS A4 (MediaBox 210x297 mm) - but `page.pdf()` defaults
`preferCSSPageSize` to false and its own `margin` to 0, so the template's
`@page { margin }` never reached the file and every version printed edge to
edge. `liaa-sagatave.mjs` passes `preferCSSPageSize: true` now, and the
template carries classic 20 mm margins all round. **Any future puppeteer PDF
here needs the same flag**, or its CSS margins are decoration.

**Why nobody saw it: the check looked at a mock-up, not the file.** I had
wrapped the HTML in a 210x297 mm box with the margins as padding and
screenshotted that - which drew margins the PDF did not have. **Check the real
PDF:** `npm run sagatave -- --png=<dir>` prints each page on its own with
`pageRanges` (Chrome lays out the whole document first, so a page printed alone
is identical to that page in the full file) and rasterises it with macOS
`qlmanage`. The mock-up approach is retired; do not bring it back.

Fitting two pages at the real 170x257 mm content box took one more cut: page 2
measured **257.5 mm in a 257 mm box**, and because `.fine` cannot split, half
a millimetre pushed the whole 13 mm block onto a third page. The pretendenti
note went (step 02 already states the three-quote rule) and the page-2 fine
print is one line (the full disclaimer and the LIAA link are on page 1).
Headroom after the CTA below: **page 1 6.2 mm, page 2 16.0 mm** - keep BOTH
above ~5 mm when editing, or the next small change spills again.

**The sagatave asks for the work - on page 1 only (13 Sep 2026).** Owner:
*"should we also perhaps nudge them to consider us as a supplier? or CTA
somewhere at the end?"* A panel sits above page 1's disclaimer: "Iekļauj mūs
savā cenu aptaujā", both offers with their prices bez PVN, then link, e-mail
and phone on one line.

- **Not at the end of the document, deliberately.** Page 2 is the protokols the
  buyer fills in and files with their application; an advert on that sheet
  would sit in their procurement record.
- **It asks to be INCLUDED in the survey**, as one of the pretendenti - the
  only thing CONTENT-RULES rule 5 allows. **Never pre-fill us into the
  pretendenti table or suggest selection criteria** on page 2: that stops being
  a template and starts steering someone else's procurement.
- Offers and prices are slots filled from `liaa.json`, not typed. The link
  carries `utm_source=sagatave&utm_medium=pdf&utm_campaign=liaa`, so GA4 can
  tell a visit from the PDF apart from one from the popup or the page.
- The first version of the panel measured **36.8 mm** and pushed page 1 onto a
  third page: in a narrow copy column the sentence ran three lines and the
  contact line two. It is a grid now, with the contact row spanning the full
  width, at 28.8 mm.

**The PDF link is cache-busted like CSS and images (13 Sep 2026).** SiteGround
serves `/faili/` with `max-age=31536000` as well - checked on the live file - so
a PDF redrawn at the same path never reaches a browser that already fetched it,
and this one was redrawn four times on its first day. The popup's `data-file`
goes through `| bust` now; `stamp` resolves any root path under `src/`, so
`/faili/` needed no change to the filter. **Any new link to a file under
`/faili/` must use `| bust`.** The one unversioned copy is the absolute link in
the n8n reply e-mail: recipients fetch it once and fresh, so that is accepted,
rather than baking a hash into the workflow that would go stale on the next
update.

**Still owner-gated, do not guess:**
1. Search Console: the three URLs and `/cenu-aptauja-liaa/` need submitting;
   I cannot sign in.
2. Whether both offers may be sold together to one client inside the annual
   cap, and what happens if the client wants only part of a scope.
3. ~~MailerLite double opt-in~~ resolved 14 Sep 2026: off, and site leads no
   longer go to MailerLite.

## "More like an agency": first attempt rejected (3 Nov 2026)

Owner: *"make it feel slightly more like an agency website, currently it barely
reads as one."* Built and shown as screenshots, then rejected outright: *"I dont
like it at all."* So nobody rebuilds it: four portfolio case cards with the
clients' own banners and two figures each straight under the hero, all six
services as motif tiles, a five-person team row, courses as icon cards without
artwork, the hero's ghost button to `/portfolio/`, and "Sazinies" as a ghost
button in the header. Everything was reverted; ask what "agency" means to the
owner before the next attempt. (Kept from the exercise: the reduced-motion
logo strip no longer lists every logo twice.)
