# Forms, lead magnets, newsletter, CRM, n8n, public tenders

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

## WhatsApp entry point (2 Sep 2026)

`.wa-float` in `base.njk` is a fixed click-to-chat link to `wa.me/37126673384`
with a prefilled Latvian message naming the page and its URL (`bareTitle`
filter strips the brand suffix). **Cyan fill by owner request** ("make the background cyan so it sticks
out") - the one deliberate exception to the one-cyan-CTA-per-viewport
rule; styled like `.btn`. Icon + label on desktop, icon on phones; back-to-top stacks above
it and the consent card sits above it on phones. `data-track="whatsapp-float"`
is there for a GTM click trigger once analytics is on. The AI assistant plan
that would sit behind it is in `docs/ai-assistant.md` — not built.

## Forms — hand-coded, MailerLite (21 Aug 2026)

**SUPERSEDED on 14 Sep 2026: the forms post to n8n and our own table - see
\"Forms go to n8n and our own table\" below.** Kept for the reasoning, the macro
note and the tests' history.

The Tally iframes are gone. `src/_data/forms.json` defines the fields,
`src/_includes/form.njk` renders them, `src/js/forms.js` submits. Import the
macro **with context** — `{% from "form.njk" import form with context %}` —
or the `forms` global is invisible inside the macro and every field silently
disappears. Two forms, `contact` and `course`; the second argument presets a
field, e.g. `form("course", { course: "SEO kurss" })`. The field lists were
read off the live Tally embeds, not invented.

**MailerLite, not Resend — the deciding factor is that this site is static.**
MailerLite's form endpoint takes a browser POST and carries no secret, so it
works from GitHub Pages as-is. A Resend API key can never reach the browser, so
Resend would need a serverless function on a host this project does not have,
purely to receive a form. MailerLite is also a list with automations (free to
1,000 subscribers / 12,000 emails a month) where Resend stores nothing, so it
would be an addition to a list tool rather than a replacement for one. The
provider sits behind an adapter in `forms.js`: switching means adding one entry
there and changing `provider` in `forms.json` — no markup changes anywhere.

- Endpoint: `assets.mailerlite.com/jsonp/<account>/forms/<formId>/subscribe`.
  If the browser refuses to let us read the response, the code retries with
  `mode:'no-cors'` — a cross-origin FormData POST is a *simple* request, so it
  still reaches the server even when the reply is opaque.
- **Every failure path falls back to a pre-filled `mailto:`** rather than an
  error message. A form that loses a lead is worse than no form.
- Honeypot field plus Latvian client-side validation. The consent checkbox is
  required and names SIA "Stonks" as the data controller.
- The MailerLite form IDs live in `forms.json` under `forms.<key>.id`. With an
  empty id the form still renders and still works — it just routes to `mailto:`.

### MailerLite objects (created 21 Aug 2026, account 1475)

| what | name | id |
| --- | --- | --- |
| group | Web — kontaktforma | `196419625361082354` |
| group | Web — kursu pieteikumi | `196419628518344585` |
| form | Mājaslapa — kontaktforma | `196419637828650760` |
| form | Mājaslapa — kursu pieteikumi | `196419640979621088` |

Custom fields added: `website`, `message`, `motivation`, `course`,
`participants` (number), `source_page`. The rest map onto MailerLite defaults
(`name`, `last_name`, `email`, `phone`, `company`).

`npm run test:forms` drives both forms in headless Chrome against the local
preview, with the MailerLite request stubbed so it asserts client behaviour
without creating subscribers: validation, Latvian messages, required consent,
honeypot, payload contents, success panel. **16/16 as of 7 Sep 2026.** It had
been failing since 4 Sep for a reason that was never the form: it drove the
course form on `/seo-kursi/`, and once all three courses got a Stripe
`bookUrl` that page renders the buy button instead, so `form("course")`
survives only on the hub. The preselect assertion went with it - the preset
path (`form("course", { course: courseName })`) is NOT dead code, it is what
`course-sessions.njk` renders for a course with no `bookUrl`, so put the
assertion back against any course that ever loses its Stripe link.

**Every submit in that test goes through the `submit()` helper, and must.**
`html { scroll-behavior: smooth }` makes scrolling asynchronous, and
puppeteer's `click` scrolls the target into view and then clicks its
coordinates - on a long page the animation is still running when the click
lands, so it hits whatever is under those coordinates. The hub's form sits
~7 200px down and failed exactly this way while the identical code passed on
`/sazinies/` at ~1 050px. The helper pins `scroll-behavior: auto` and centres
the button first. Suspect this the moment a headless click "succeeds" and
nothing happens.

**The contact form asks for the monthly ad budget (12 Sep 2026).** Owner
wanted low-budget enquiries screened before the free call, so the form has a
required `budget` select: under 1 000, 1 000-3 000, 3 000-10 000, over 10 000,
and "Neattiecas (interesē cits pakalpojums)" so a video, SEO or automation
enquiry is never blocked by it. The hint says *"ko maksā reklāmas platformai"* -
the same confusion the meta description had, where a bare amount read as our
fee.

**It rides INSIDE the message field, and that is deliberate.** A field marked
`"into": "message"` in `forms.json` is folded by `collect()` in `forms.js` into
that field as a labelled line ("Reklāmas budžets mēnesī: 1 000-3 000 €",
then a blank line, then what they wrote). Reason: **there is no MailerLite
credential on this machine** - `.env` holds only `OPENAI_API_KEY` - so a
`budget` custom field cannot be created from here, and `fields[budget]` for a
field MailerLite does not know might be refused. A refused submission falls
back to the `mailto:`, which is a worse lead. Folding needs nothing created and
loses nothing. **To give it its own column later:** create a `budget` text
field in MailerLite, then delete the `"into"` line. `collect()` feeds both the
MailerLite post and the mailto, so neither path can miss it.

`npm run test:forms` is **17/17** and one of those checks is exactly this: the
payload carries the budget inside the message and sends no `fields[budget]`.
The happy-path fill sets the select too, or the consent assertion before it
would pass for the wrong reason.

**Resolved 14 Sep 2026: the owner turned double opt-in off on both forms, and
the site no longer posts to MailerLite at all.** The original note: A submitted enquiry
lands as `status: unconfirmed` until the person clicks a confirmation email.
The lead and every custom field are still stored and visible in the dashboard,
so nothing is lost, but unconfirmed subscribers cannot be emailed in campaigns
and group-join automations generally will not fire for them. That is sensible
for a newsletter and wrong for "tell us about your business" — turn it off for
these two forms in the MailerLite dashboard if enquiries should arrive
confirmed. Left as-is because it is a consent decision, not a technical one.

## Forms go to n8n and our own table (14 Sep 2026)

Owner: *"wouldn't it make sense to go forward with resend and our own database
instead? My mailerlite plan ends in november anyway"*, at about 400 € a year.
Checked first: the site only added contacts to MailerLite (once double opt-in
was off, no e-mail to a site visitor went through it), while the real use was the
monthly newsletter to about 2 100 subscribers. Resend would cost MORE for that
list (free to 1 000 contacts, then $40 a month), so only the leads moved.

- **Every form and both popups post to ONE n8n workflow**, *Mārketinga Skola —
  mājaslapas pieteikumi* (`uSmnXxiT4rUcVAGj`), via `forms.json -> endpoint`.
  Nodes in order: parse and gate (key, known form, every value clipped) →
  **insert into the data table `Mājaslapas pieteikumi` (`mpmOl8vcDnghCunc`)** →
  respond `{"ok":true}` with `Access-Control-Allow-Origin:
  https://marketingaskola.lv` → Gmail to Rihards → IF → the fixed Latvian reply,
  for `liaa`, `liaa-sagatave` and `lapas-parbaude`. `contact` and `course` get
  no auto-reply: Rihards answers those himself.
- **The row is saved BEFORE the site hears ok**, and the e-mails come after, so
  a Gmail failure cannot lose a lead. Failures go to the shared alert workflow
  `R9OmXjBXdhYetZkM`; successful executions are not stored, since the table holds
  the data.
- **The path is still `liaa-lead`.** The LIAA form used it first, and keeping it
  meant no gap while the workflow and the site deployed separately. Rename both
  sides together, if ever.
- **`forms.js` waits for the answer now.** text/plain keeps the POST a simple
  request with no preflight, and the CORS header lets the browser read `ok`. A
  refusal, a network error, an unreadable reply or 15 s of silence hands the
  visitor the pre-filled `mailto:` as before. The popups still fire and forget:
  the file or the report is on screen either way.
- **The `consent` column decides who may get a newsletter.** `pieteikums` for the
  forms (their checkbox covers contacting them about the enquiry, nothing more),
  `materiali` for the popups (theirs says we may send useful materials). Only
  `materiali` rows may go on a list. Enquiries used to land in the very
  MailerLite list the newsletters went to.
- **The newsletter stays on MailerLite until the plan ends in November**, then
  moves to a free tool with the WHOLE list: the owner said not to clean it, so
  the inactive subscribers move too. Not done yet. Until then, popup sign-ups
  (`materiali`) wait in the table; nothing adds them to a list.
- `npm run test:forms` is **19/19** and stubs the lead endpoint AND every other
  n8n webhook: it used to let the Meta CAPI relay call through, so each run sent
  a fake Lead to Meta.

**Found alongside: the CAPI relay ignored cookie consent.** `msTrack` called it
whether or not the visitor had clicked "Piekrītu", so a hashed e-mail reached
Meta even after "Noraidīt". It is gated on `granted` now, like the pixel.

## Newsletter: Sender, drafted by Claude (15 Sep 2026)

Owner, 15 Sep 2026: move the newsletter from MailerLite (plan ends November) to
**Sender** (sender.net, free up to 2 500 subscribers), keep the whole list, and
let Claude write the issues. Rejected on the way, so nobody reopens them:
building our own sending (it saves about 20 cents a send and puts the
deliverability of the marketingaskola.lv domain, which also carries client
e-mail, at risk) and Resend (free only to 1 000 contacts, then $40 a month).

- **Claude creates each issue as a Sender DRAFT through Sender's MCP connector**
  (`https://mcp.sender.net/mcp`, OAuth with the owner's login). The connector
  never sends or schedules: the owner opens the draft and presses Send.
- **The Sender API is NOT in the free plan** (it starts at Standard, about $6 a
  month). Fully automatic sends and an automatic sync of popup sign-ups would
  need it, so on free, new `materiali` rows from the n8n table are added in
  batches through the connector.
- **One template, issues as JSON.** `npm run newsletter -- newsletters/<issue>.json`
  renders `templates/newsletter.html` into `newsletters/<issue>.html`
  (gitignored). Tables and inline styles only; white body like the blog
  articles, navy header and footer, cyan only as the tick before each eyebrow.
  Every site link gets `utm_source=sender&utm_medium=email&utm_campaign=<issue>`.
  The renderer refuses to write with an unfilled slot or without Sender's
  unsubscribe merge tag in the footer. **Sender reads Liquid tags,
  `{{ unsubscribe_link }}`:** a legacy `{$unsubscribe_link}` is stored as-is and
  reaches subscribers as literal text, so the renderer refuses any `{$` token.
- **Drag-and-drop editor designs cannot be created through the API or the
  connector**, only HTML or text. That is why the template exists.
- **Write every issue gender-neutral.** The MailerLite sends went out in a
  female and a male version because Latvian participles change with gender
  (pieteicies / pieteikusies); neutral wording makes one send enough.
- **LIAA copy in a newsletter follows CONTENT-RULES.md** like a page does:
  conditional wording, prices bez PVN, supplier and never approver. Any issue
  that mentions LIAA gets `liaa-disclaimer.njk` in its footer word for word:
  the renderer reads the include the pages use, so the e-mail cannot drift
  from them and nobody has to remember it.
- **marketingaskola.lv passes SPF, DKIM and DMARC in Sender since 15 Sep 2026**
  (`list_domains` shows `ready_to_send`; drafts could be created before that).
  DNS is at SiteGround (`ns1/ns2.siteground.net`), in Site Tools → Domain → DNS
  Zone Editor. **The SPF record is the TXT row named `marketingaskola.lv.` in
  that list**, not a separate SPF screen: Email → Authentication answers "You
  don't have access to this tool" for this login. The records as set that day:
  - TXT `marketingaskola.lv.` =
    `v=spf1 a mx include:marketingaskola.lv.spf.auto.dnssmarthost.net include:_spf.mlsend.com include:sendersrv.com include:_spf.google.com ~all`
    ONE SPF record, 8 of the 10 DNS lookups SPF allows. The previous value used
    7, two of them on `+a +mx` repeating `a mx`.
  - CNAME `sender._domainkey` → `dkim.sendersrv.com`
  - TXT `_dmarc` = `v=DMARC1; p=none;` (monitoring only, rejects nothing)
  - TXT `google._domainkey` = Google Workspace's 2048-bit DKIM key, generated
    by the owner in Google Admin and published the same day

  Drop `include:_spf.mlsend.com` when MailerLite ends.
- **Found alongside, 15 Sep 2026: Google Workspace was missing from the
  domain's mail authentication.** The MX is `smtp.google.com`, yet the SPF
  record had no `include:_spf.google.com` and there was no DKIM key at the
  default `google._domainkey` selector. The merged SPF record adds the Google
  include, and the DKIM key from Google Admin (Gmail, Authenticate email) is
  published at `google._domainkey` since the same day. Gmail only signs with it
  after "Start authentication" is clicked there, which takes the Workspace
  admin's own sign-in (a passkey), so it is the owner's click.

## Lead magnet: the automated page check (8 Sep 2026)

**RETIRED from the popup on 11 Oct 2026** - the only lead magnet is the
automation quiz now (see "One lead magnet, marketing automation, public
reviews"). Kept for the workflow notes, which still describe the audits
workflow and the `lapas-parbaude` branch of the leads workflow.

**Since 12 Sep this is ONE OF TWO offers behind the same popup** - see "Two
lead magnets, one engine" under the LIAA section. Everything below still
describes the page check and still governs it; what changed is that it now
runs on the blog and the course pages rather than everywhere.

Owner asked for a lead magnet, "free ad or automation audit", as a popup.
Built as an **automated on-page check**, deliberately not as a free audit.

**Why the naming matters.** The copy rules forbid advertising free advice, to
protect the paid consultation. A machine-generated report is not advice, so it
does not breach that rule - but only while it stays machine-generated. It
reports ONLY what one HTTP fetch of the visitor's page can prove and routes
every interpretation to `/marketinga-konsultacijas/`. **Do not add judgement,
scores, recommendations or anything a human would have to stand behind**, or
it becomes the free consulting the rule exists to prevent.

- **n8n workflow `PxXdIWi34gIyEfMz`** (`POST /webhook/audits`) fetches the URL
  and returns nine checks as JSON: GA4, Meta pixel, Google Ads tag, title
  length, description length, H1 count, viewport, structured data, og:image.
- **Consent-gated tracking is reported as "could not verify", never as
  missing.** Tags that load after a cookie banner are absent from the served
  HTML, so a flat "no GA4" would be wrong on every well-built site -
  marketingaskola.lv included. A detected consent manager downgrades those
  three checks. Verified: the site scores 8 ok / 1 unknown / 0 failures on
  itself, and 6 failures on a bare page.
- **Superseded 14 Sep 2026:** the e-mail goes to the leads workflow and our own
  table now (see "Forms go to n8n"); the audit webhook still receives only the URL.
- **CORS is pinned to `https://marketingaskola.lv`** in the respond node.
  n8n answers the preflight itself (verified: 204 with the right headers), so
  a JSON POST works from the site and from nowhere else. It therefore CANNOT
  be tested from `localhost` - the local failure path is the expected result.

**The popup never opens immediately.** Google treats an interstitial covering
content on arrival as a mobile ranking problem, and it is rude. Twenty seconds
of arming, then exit intent on desktop or 55% scroll on phones; once per
visitor, 60 days after a dismissal; **never while the cookie banner is still
open**, because two overlays on a first visit is how people leave. Suppressed
on `/sazinies/`, `/privatuma-politika/`, `/marketinga-konsultacijas/` and any
`noindex` page. `src/js/leadmagnet.js`, `.lm*` in the stylesheet.

**On phones it is a BOTTOM SHEET, not a full-screen panel (9 Sep 2026).**
Owner: *"maybe don't make the popup full screen on mobile"*. The `max-width:
560px` rule used to set `place-items: stretch` and `min-height: 100%`, so the
panel covered the article edge to edge. That is an interstitial, which is the
exact pattern the 20-second delay and the scroll gate exist to avoid, so the
markup was undoing the timing work. It now aligns to the bottom
(`place-items: end stretch`) and caps at `88svh` with its own `overflow-y`.
**`svh`, not `vh`** - `vh` on a phone measures the viewport without the
browser chrome, so 88vh still pushed the submit button under Chrome's toolbar;
a plain `88vh` line stays above it as the fallback. Measured with the result
state, which is the tallest the sheet ever gets: at 360x640 it scrolls inside
itself and the CTA stays reachable, and 77px of the page still shows above it.

**The copy leads with the stake, not the disclaimer.** The first version
opened on "Bezmaksas pārbaude" with an abstract headline and carried the
same caveat twice, once in the body ("To veic robots, nevis cilvēks") and
again in the fine print. Owner: *"this doesn't sound very exciting"*. It now
names what is actually checked (nine points, listed) and why it matters, using
the site's own true line: measurement breaks quietly, the ads keep spending
and the data stops arriving. **Specificity is what makes this exciting, not
adjectives** - and it stays inside the rule above, because naming the nine
machine-checkable points is not advice. One caveat remains, in the fine print
only.

**Resolved 14 Sep 2026:** double opt-in is off, and the popup's e-mail goes to
our own table now.

**THE REPORT IS THE E-MAIL NOW (25 Sep 2026).** Owner: *"send the results to
the email instead of popup, and use it as lead gen as it should be done."*
Until then the nine checks rendered in the popup and the address was decoration
- a throwaway one cost the visitor nothing, which is the definition of a lead
magnet that is not one. Two days earlier it was worse: `lapas-parbaude` had no
entry in the workflow's `replies` map, so `sendReply` was false and a visitor
who typed a real address heard nothing at all.

- **The browser no longer calls `/audits`.** `leadmagnet.js` posts once, to the
  leads workflow, and that workflow calls the audits webhook itself
  (`Palaist pārbaudi`), composes the report (`Salikt atskaiti`) and sends two
  mails: the lead alert to Rihards first, then the report to the visitor.
  `site.analytics.auditUrl` and `data-audit` are gone with it, and so are
  `.lm-checks`/`.lm-check`/`.lm-mark`.
- **The checks are still defined exactly once**, in
  *Mārketinga Skola — automātiskā lapas pārbaude* (`PxXdIWi34gIyEfMz`), which is
  now an internal function rather than a browser endpoint. Its CORS pin no
  longer matters, and neither does the old "cannot be tested from localhost"
  problem for the checks - but it still applies to the LEADS webhook, so on
  localhost a page-check submit lands on the mailto fallback. That is the
  expected local result.
- **The call happens AFTER the site has its `{"ok":true}`**, so a slow page
  cannot make the popup wait. The row is still saved before anything else, so
  neither the checks nor Gmail can lose a lead.
- **The report's body cannot be a fixed literal, so the rule moved to its
  inputs.** Every line in it is either fixed text or a sentence our own checker
  wrote; the ONLY thing from the browser is the page's **host**, re-derived in
  the node and allowed only `[a-z0-9.-]`, because a hostname cannot carry a
  sentence. Never print the raw url, never anything out of the fetched page.
  That is what keeps a public webhook from becoming a relay for
  attacker-written text.
- **No prices and no course hours in the mail.** n8n cannot read
  `courseSessions.json`, so a number typed there would be one more place a
  price lives with nothing to keep it in sync. The three links carry the
  numbers.
- **It still reports only what one fetch proves** and routes every
  interpretation to the paid consultation, exactly like the on-screen report
  it replaced. Consent-gated tags are still "could not verify", with the
  reason and a manual check spelled out, and the mail ends on an invitation to
  reply - a machine report that starts a conversation is the whole point.
- **Rihards's alert carries the result now**: the tally in the subject
  (`- 6/9 prasa uzmanību`) and the failures by name in the body. Before this it
  was an address and a URL, which said nothing about who was worth calling.
- The popup's confirmation panel names the address the report is going to,
  because a typo is the one failure the visitor can still fix. A failed post
  falls back to a pre-filled `mailto:` and deliberately does NOT write `seen`,
  so a lost lead can be asked again.

Verified end to end against `example.com` before the site side shipped: one
POST, `{"ok":true}` in 2 s, and both mails delivered - subject
`example.com: 6 punkti prasa uzmanību`, six `!` lines, three `+`, and the alert
`- 6/9 prasa uzmanību`. The two test rows in the table are from that.

### The lead form goes to two places, and neither waits for the other

**Superseded 14 Sep 2026:** MailerLite is out, and the one workflow saves the
lead first and then answers the site (see \"Forms go to n8n\"). The notes below
on the key and the fixed replies still hold.

`forms.json -> forms.liaa` renders through the same macro as the other two
forms. MailerLite keeps the lead; a webhook e-mails the enquiry to Rihards and
sends the applicant a fixed confirmation. `forms.js` fires the webhook
(`notify()`) BEFORE the provider and never awaits it: the two destinations
must not be able to take each other down.

- n8n workflow **"Mārketinga Skola — LIAA pieteikumi" (`uSmnXxiT4rUcVAGj`)**,
  `POST /webhook/liaa-lead?k=...`, published 12 Sep 2026. Gmail credential
  `D3Ad44nbxH1ffQZC` (Marketinga skola). Verified end to end: a wrong key dies
  in the Code node with nothing sent, a good one sends both messages.
- **The key is obfuscation, not authentication** - it ships in client JS,
  exactly like `capiSecret`. It rides in the QUERY STRING and the body is
  `text/plain` on purpose: both keep the POST a *simple* request, so there is
  no preflight and no CORS to configure. A custom header would need both.
- **The auto-reply echoes no user input** - only the recipient address varies.
  The webhook is public, so a fixed template is what keeps it from being a
  relay for attacker-written text. Keep it that way.
- **Residual risk to watch:** anyone who reads the key can make the workflow
  send that fixed Latvian confirmation to an arbitrary address. Volume is the
  only real exposure; if it is ever abused, rotate the key in `forms.json` and
  the Code node, or put a rate limit in front of it.

**`data-into` used to work on selects only.** `form.njk` emitted the attribute
in the `select` branch and nowhere else, so a TEXT field marked `into` was
silently dropped by MailerLite as an unknown field. The LIAA form has two
(`regnr`, `tirgus`), which is how it surfaced. Fixed; the input branch emits
it too. If a field's answer is not arriving, check that first.

## One lead magnet, marketing automation, public reviews (11 Oct 2026)

Owner: *"I also want to change the current lead magnet on the website as dont
think it applies for most of the site visitors... maybe an automation quiz to
see what things can be automated in marketing easily to save money and time..
also, for the AI and automation section in pakalpojumi, I want to focus on
marketing automations specifically."* Asked and answered: the quiz is the ONLY
lead magnet, its result arrives by e-mail, and the page moves.

**The AI service is `/marketinga-automatizacija/` now.** `git mv` from
`ai-un-automatizacijas.html`; the old URL 301s in `src/.htaccess`, and
`check-live.mjs` probes that redirect, so it is covered by every deploy. Nav,
footer, `llms.txt`, the imagery manifest, `seo-audit.mjs`, the hub tile, the
homepage tile and five posts link the new URL. Cell 06 became "Konversiju dati
reklāmai" (Conversions API), the one marketing automation the page lacked.
The motif include keeps the name `motifs/ai.njk`; the file name is not public.

**The quiz: `/automatizacijas-tests/`: four questions, a free scorecard, then
AI.** Rebuilt twice on 11 Oct 2026. First as a nine-question scorecard (owner:
*"we can make this better. Also, use natural latvian language"*), then cut down
(owner: *"make it shorter, present more value upfront, and make it more
personalized... wire in actual LLM to go through their responses and maybe even
LP/website"*). Asked and answered: the scorecard is free, the e-mail is asked
only for the AI analysis, and the AI text goes out by e-mail too, with
safeguards.

- **Four questions, one per area**, in `src/_data/quiz.json`: a form filled in
  on a Friday evening (Pirmā atbilde), where leads land (Pieteikumi), people who
  asked and did not buy (Tie, kas vēl domā), and which ad brought the last
  client (Reklāmas mērīšana). Four realistic answers each, none obviously
  "right" (the quiz-and-leadgen-asset-builder skill's rules). Each option has
  `need` (0 in order, 1 partly, 2-3 needs attention), `score` per automation
  code and usually a `find` sentence.
- **The result appears at once, no e-mail**: the four areas on a three-square
  meter, then "Ar ko sākt": codes with 2 points or more, top three, each with
  **Šobrīd** (the visitor's own answer, told once across the list) and
  **Risinājums**. White and grey only; no cyan in the scorecard.
- **Then the AI step**: "Gribi ieteikumus tieši savam uzņēmumam?" asks for the
  website (optional) and the e-mail (required) plus the `materiali` consent.
  `quiz.js` posts ONE text/plain request to `quiz.aiEndpoint`, waits up to 60 s
  with a progress line that says what is happening (it takes about 20 s), and
  renders three suggestions: what the page offers, then per item why and a
  first step. A failure offers a pre-filled mailto, as everywhere else.
- **n8n: *Mārketinga Skola — automatizācijas tests ar AI*
  (`4YG4HJztvL4OobWv`, `POST /webhook/tests-ai?k=`).** Validate (key, e-mail,
  answer INDEXES, levels and codes against fixed patterns, a public hostname,
  daily limits) → save the row in *Mājaslapas pieteikumi* → if allowed:
  Firecrawl (`/v1/scrape`, the existing *Firecrawl API* key) reads the page as
  markdown and raw HTML, a Code node detects forms, e-mail/phone fields,
  WhatsApp, chat and booking tools, Meta pixel / GA4 / GTM / Ads tags and a
  consent manager, and Claude (`claude-sonnet-5-5`, *Anthropic account*) writes
  JSON → clean and assemble → answer the page → alert Rihards → mail the
  visitor. Gmail is the *Marketinga skola* account; creation auto-picked the
  personal one and it was corrected.
- **The site sends only indexes and codes.** The workflow holds its own copy of
  the four questions, area names and fallback titles, so **question text,
  option order and area names in `quiz.json` must match it**. The page text is
  fenced in the prompt as data, and the model is told to ignore instructions
  inside it.
- **The AI text is cleaned before it goes anywhere**, because our domain sends
  it to an address the visitor typed: tags, links, bare domains, e-mail
  addresses and phone numbers are stripped and lengths capped. If the reply is
  not valid JSON with at least two suggestions, the fixed suggestions go out
  instead and the alert says so. Tested with a reply that tried to slip in a
  link and a phone number.
- **Daily limits in workflow static data** (production runs only): 150 AI
  analyses a day in all, three per e-mail and three per site. Past a limit the
  visitor still gets the fixed suggestions and the lead is still saved.
- **Two settings that failed first, worth knowing:** the Anthropic node returned
  "Bad request" until its options were rewritten without a temperature, and the
  first real reply was cut off at 1 500 tokens because the model's thinking
  counts too, so the JSON never closed. `maxTokens` is 3 000.
- **Tested for real on 11 Oct 2026** (executions 20248-20251) against
  fitosauna.com with the table and both mails switched off: about 20 s, and the
  suggestions used the page (two forms, a consultation offer, the 30-day
  guarantee, pixel and GA4) together with the answers. Successful executions
  are not stored; errors go to the shared alert workflow.
- **The older path in the leads workflow** (`automatizacijas-tests` in *Parse
  and gate*, its AREAS/QUIZ tables) is no longer called by the site. It is
  harmless and was left in place.
- **The form is `data-quiz-form`, never `data-form`.** `forms.js` binds every
  `form[data-form]`.
- **Linked from** the popup, the automation page's application section and the
  closing section of `/marketinga-automatizacija-ar-ko-sakt/`.
- **All of its Latvian went through `lv:review`.** Grammar worth remembering: a
  `lai` purpose clause takes the conditional ("lai ... ierakstītu", "lai dati
  nonāktu"), and "sagatavoja AI, balstoties uz", not "no", answers.

**The popup is an invitation now, not a form.** `leadmagnet.js` keeps the
tuned timing (20 s, exit intent on desktop, 55% scroll on phones, never with
the cookie banner open) and offers one button, "Sākt testu". A dismissal or a
click through mutes it for 60 days; finishing the quiz writes `seen` for good.
Off on `/sazinies/`, the privacy policy, the consultation page, the quiz itself
and the four LIAA pages. **The LIAA sagatave and the page check are no longer
offered by the popup.** The sagatave PDF still exists and is linked from the
LIAA pages and `/cenu-aptauja-liaa/`; the audits workflow still exists and is
still called by the leads workflow for `lapas-parbaude`, which nothing on the
site sends any more. Git has the two-variant popup.

**Public reviews (owner: *"incorporate more reviews from FB and google on the
page for social proof"*).** Read on 11 Oct 2026 in the owner's Chrome, with
permission: Google 5,0 from 16 ratings (eight with text), Facebook 100%
recommend from 6 (only one text is public). `src/_data/reviews.json` holds the
totals, the profile links and nine quotes; `reviews-badges.njk` renders the
two totals as links to the profiles and `review-cards.njk` renders quotes as
the existing `.testimonial` columns, footer "Google atsauksme" /
"Facebook atsauksme".

- **Quotes are the reviewers' own words.** Only obvious typos were corrected
  (aģentūŗām, matreālu, apgūšana, sadarību) and two long ones end at a full
  sentence; nothing reworded. Names are first name plus initial, like the
  existing testimonials. Edit `reviews.json`, never the pages.
- **Placed:** the homepage's testimonials section (badges on top, a second row
  of three under the client quotes), a new section 05 "Atsauksmes" on
  `/meta-reklamas-kurss/` (six quotes; sections after it renumbered 06-10),
  and two under the client logos on `/facebook-reklama/`. Toms's Google review
  ("10+ freelanceri un aģentūras") is there because it answers the
  burned-before objection that page is written against.
- **Phones get one row** (`.row.reviews + .row.reviews` is hidden under 640px):
  six stacked quotes ran 2 000px, and the badges link to all of them.
- **No AggregateRating schema.** Google treats reviews a business publishes
  about itself as ineligible for review rich results, and marking them up
  risks a manual action for nothing.
- **The totals go stale.** Re-read both profiles before quoting the numbers and
  update `read` in the data file. Stars and the thumb are white, never cyan.

## Iepirkumu radars: weekly public-procurement digest (2 Nov 2026)

Owner, 13 Oct 2026: *"an automation that does weekly publiskie iepirkumi
calls for ai / automation / marketing services for Mārketinga Skola to
potentially apply for."* Design and fit definition:
`docs/superpowers/specs/2026-10-13-iepirkumu-radars-design.md`.

- **n8n workflow *Mārketinga Skola — iepirkumu radars* (`Qa4JJCGYINDrj1QG`)**,
  Monday 07:00 Europe/Riga. Reads the previous Monday-Sunday from
  `open.iub.gov.lv/data/notice/YYYY/MM/DD-MM-YYYY.json` → rough CPV + keyword
  filter → Claude Sonnet 5.5 picks the fits → one e-mail to Rihards **only when
  something fits**. A quiet week sends nothing; a Claude failure still sends the
  rough list marked `nešķirots`; all seven days failing throws to the alert
  workflow `R9OmXjBXdhYetZkM`.
- **IUB open data is the only source, on purpose.** It carries every published
  Latvian notice, including the above-threshold ones also sent to TED, so the
  TED API adds nothing. Under 10 000 € nothing is published anywhere.
- **Day files are finalised at about 02:13 Riga the next night**, so Sunday is
  complete by Monday 07:00. The current day's file grows during the day and is
  never read. n8n Cloud reaches open.iub.gov.lv without a challenge (measured;
  unlike SiteGround).
- **Claude returns only an index, a score and one sentence.** Title, buyer,
  deadline, value and links come from the notice, and everything is escaped, so
  the model cannot invent a deadline or a link. The fit definition, including
  what is NOT a fit (event technical production such as the Liepāja 2027
  tender, printing, IT systems), is the prompt in the node *Atlasīt
  kandidātus*: change it there.
- **Narrowed on 3 Nov 2026 to the core only** (owner: *"keep only the most
  relevant ones... vides reklāma we dont do for sure. Focus on Marketing
  education; automations, digital ads mostly"*): digital ads (incl. digital
  media planning and buying), marketing education, marketing automation and AI
  for marketing. Outdoor, print, TV, radio, PR, events, websites or video on
  their own are out, and mixed media buying stays only when online is clearly
  the main part. Only score-3 fits are mailed. On 26 Oct-1 Nov it kept
  Jūrmala's digital media tender and dropped Rīga's media buying (half radio
  and outdoor), LDVC's health campaign and Čehova teātris' outdoor ads.
- **The notice text cannot tell you whether we qualify.** Read the nolikums
  before bidding: agency tenders ask for a minimum average turnover, named
  Meta, Google and TikTok certificates and dated campaign proof, and a gap can
  usually be closed only with a joint bid. SIA Stonks' own turnover is public:
  data.gov.lv dataset `gada-parskatu-finansu-dati` (CKAN `datastore_search`
  by `legal_entity_registration_number`, then the P&L resource by
  `statement_id`). EIS documents download with a plain GET once the file id is
  known; the id appears only after the page's own `viewDocument()` opens the
  document modal.
- **To re-run an old week:** set `TEST_END` in *Nedēļas faili* to the Monday
  after it, disable *Nosūtīt Rihardam*, run by hand, then put both back. Never
  publish with `TEST_END` set.
- `pil-discussion` is a "Paziņojums par apspriedi" (the e-mail lists it under
  Gaidāmie); deadlines sit in `lots[].tenderingProcess` (or
  `deadlineTimeComment` for an apspriede); `mk-contract` has no CPV and no EIS
  link, only the public notice at `eformsb.pvs.iub.gov.lv/show/<identifier>`.
- **Verified 2 Nov 2026:** 6-12 Oct picked VIAA's communication campaign,
  Rīga's media-planning apspriede and Vidzeme's mentoring, and left Liepāja,
  CCTV and printing out; 26 Oct-1 Nov sent a real e-mail with five fits.
- **Not built:** reading the nolikums for turnover or reference requirements, a
  trainee category, and a dead-man's switch for a cron that stops (the same gap
  as the uptime monitor).

## Client CRM (3 Nov 2026)

Owner: *"Build a CRM ... that logs all current / past clients based from fireflies
and whisperflow calls / schedules and emails in rihards@marketingaskola.lv and
updates them automatically / reengages if we havent talked with them in a while."*
Nothing of it lives in this repo; this section is the map.

- **Store: Notion database "Mārketinga Skola clients"** in Business Hub
  (`5ad217e7b0f642c2b555bf2d35c5a5e9`, data source
  `collection://0d83017e-c13c-4bd4-8c74-90479fdb6ef1`). One page per client, call
  notes as dated History bullets, newest first. Views: "Needs contact", a
  board by Status, "Upcoming meetings", "Top clients" and "Open next steps". The empty "Contacts and CRM" template in Personal Hub is
  unrelated.
- **"Needs contact" is a CHECKBOX the daily task sets, not a formula.** Notion
  views silently drop a filter on a formula, and SQL queries cannot read
  formulas either. "Days since contact" is a formula for display only.
- **Daily scheduled task `client-crm`** (`~/.claude/scheduled-tasks/client-crm/`,
  09:00, state in `state.json`). It reads Wispr Flow, Fireflies (only when its
  connector is signed in), the rihards@ calendar, rihards@ mail and the invoicing
  app, updates pages, and writes **at most 3 Gmail drafts a day, never sends**.
  Nudge after: active 30 days, prospect 21, partner 60, past client 120.
- **rihards@ mail goes through n8n, not the Gmail connector.** The Claude Gmail
  connector is signed in as support@starfleetportraits.com. *Mārketinga Skola —
  CRM Gmail* (`RroQybrX2kAAHetZ`) does contacts, message search and drafts with the
  "Marketinga skola | Gmail account 2" credential. **It is unpublished on purpose**:
  the task runs it with MCP manual executions, so no public URL can read the
  mailbox.
- **Wispr Flow mixes clients with private sessions** (coaching, therapy, the
  accountant, team calls). The task logs only client, prospect and partner
  calls; on 3 Nov 6 of 13 recordings qualified.
- **The backfill, 3 Nov:** 71 rows. 41 clients from the invoicing app (26 of them
  have no invoices there, so they carry no dates and are never nudged until
  something new happens; 12 got a contact and a date in the second sweep below), about 20 prospects from Calendly consultation-booking
  forms, partners from calendar and calls. Internship applicants, a thesis
  interview and vendors were left out. Five empty-form bookings carry
  *Do not nudge* until someone checks who they are.
- **Same day: a six-month sweep and the Fireflies import** took it to 80 rows. Sent
  mail since May, the website leads table and Fireflies' 37 recordings (signed in
  that day; summaries plus an `app.fireflies.ai/view/<id>` link on each page).
  Fireflies only ever recorded calendar meetings and stopped on 13 Oct 2026, when
  Wispr Flow took over; the task also reads its recap emails if the connector
  ever drops. Course participants (LIFT, Thinkific, the monthly Meta course) are
  NOT CRM rows unless they are a company with an ongoing relationship.
- **The task also reads the website leads table** (`mpmOl8vcDnghCunc`) and skips
  tests and brand-impersonation spam: a "KitchenAid" partnership offer from
  kitchenaidglobal.us arrived through the contact form on 22 Oct 2026.
- **Received mail from before mid-2025 carries a SENT label in rihards@**
  (a mailbox migration), so the label cannot tell direction. The helper read it
  and counted clients' replies as Rihards's own; since 3 Nov 2026 both of its code
  nodes decide by the From address. `in:sent -from:me after:2025/06/01` returns
  nothing, so only older mail is affected. `category:primary` matches nothing in
  this mailbox either: filter with `-category:promotions` and the other negatives.
- **Wide sweeps pass `minSent`/`minReceived`** to the contacts action. The Dec 2025
  cold outreach ("100% līdzfinansēti mārketinga kursi", Woodpecker) and the LIFT
  course mailings otherwise fill a 2 000-message window with one-way mail, and
  the window silently ends weeks short of its start date.
- **Second sweep, 3 Nov 2026: Jan 2025 to Apr 2026, received mail only.** It found
  ten relationships the first pass missed, among them Baltyre (Meta lead-gen test),
  Dares4Us (the Kickstarter video), Paracelsus (Meta ads Jul to Oct 2025), CLEANTECH
  LATVIA (members' lecture) and six leads that stalled after an offer or a call. The 26 invoice-app clients
  with no invoices turned out to be 2023 to 2025 company course orders; 12 now
  have a contact, the rest have no mail in rihards@. 90 rows after it.
- **Vendors look like clients in a sweep.** Aleph Holding (ad payment partner),
  Capital (Apple repairs), Sistering and vDisain (selling to us), notscheduled.com
  (a LinkedIn agency Rihards booked) and Open.lv's school mailings are not rows.
  FiveFox Media (Pixel and CAPI session, audit docs, Oct 2025) is unclear and left out.
- **Newsletters from a client's domain are not contact.** RBS sends course
  announcements from lift@rbs.lv and info@rbs.lv; the task counts an email only
  when Rihards sent one or it is written to him personally.
- **Wispr Flow does not record calls on the phone.** Notetaker runs on Mac and
  Windows only and captures what plays on the computer (Meet, Zoom, Teams,
  WhatsApp, FaceTime) plus in-person talk through the laptop mic. Fireflies only
  ever recorded calendar meetings, so dropping it loses nothing.
