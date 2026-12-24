# Deploy incidents, caching, links, migration from WordPress

Moved word for word from CLAUDE.md on 2026-12-24. Newest facts win: many entries are dated.

## A red deploy usually still shipped — check WHICH step died (8 Sep 2026)

`deploy.yml` goes red often, and the run's status on its own tells you
nothing. Three distinct failures, and **only one of them keeps changes off the
live site**:

| Failed step | Ran before rsync? | Is the change live? |
| --- | --- | --- |
| `Run npx @11ty/eleventy` | yes | **No** — real build break |
| `SSH key` | yes | **No** — nothing uploaded |
| `Smoke test the live site` | no | **Yes** — upload already succeeded |

- **Build break** is almost always front-matter YAML: an unescaped `"` inside
  a double-quoted `description:`. That took three consecutive red runs on
  5 Sep before it was spotted, because it was misread as a shell artefact.
- **`SSH key`** is five `Connection timed out` attempts to the SiteGround
  host, before rsync, so nothing reaches the server. Seen 8 Sep 21:09 UTC.
  It cleared on `gh run rerun <id> --failed`, so treat it as intermittent
  before assuming a broken credential.
- **`Smoke test the live site`** runs last, after rsync, the SSH verify and
  the cache flush. A failure here means the deploy worked and the *test* is
  wrong or the runner was challenged. `check-live.mjs` exits 3 for
  SiteGround's `protect_captcha` and the workflow downgrades only that to a
  warning; any other non-zero is a hard failure.
  **Since 9 Oct 2026 a challenge PART-WAY through the run is caught too.** It
  used to be detected only on the first fetch, the sitemap; on 9 Oct all 67
  pages passed and then the two legacy-redirect probes were challenged, read
  as broken redirects, and a good deploy went red. Every probe now treats a
  202 as "not verified": it is listed as `SKIP`, and if nothing actually
  failed the run exits 3 and becomes the warning. A real failure still exits
  1 first. Tested against a stub server that answers two paths with a 202.

**The trap this created:** `check-live.mjs` asserted that `/seo-pakalpojumi/`
301s to `/pakalpojumi/`. When that URL became a real page on 8 Sep the
assertion was not updated, so every deploy went red at the last step while
deploying perfectly. Two days of that trains you to wave red runs through —
and the very next failure was the SSH one, which genuinely had shipped
nothing. **Fix a failing smoke test the day it starts failing.**

`gh` is logged in on this machine, so `gh run list`, `gh run view --log-failed`
and `gh run rerun <id> --failed` all work directly.

**Do not grab the run id with `--limit 1` straight after a push.** GitHub has
not created the run yet at that moment, so you get the PREVIOUS run, watch it
succeed, and then read a live site that has not been updated - which looks
exactly like a deploy that ran and did nothing. Filter by the commit instead:

```
SHA=$(git rev-parse HEAD)
RID=$(gh run list --workflow=deploy.yml --limit 10 --json databaseId,headSha \
      -q ".[] | select(.headSha==\"$SHA\") | .databaseId" | head -1)
```

**A fourth status: `cancelled` is not a failure.** The workflow sets
`concurrency: { group: deploy, cancel-in-progress: true }`, so pushing again
while a deploy is running kills the earlier one. Two commits in quick
succession therefore leave a `cancelled` run behind that never deployed, and
only the last push's run matters. Do not go debugging a cancelled run.

**The cheapest proof a CSS/JS change actually reached visitors** is the
cache-bust hash: compute `sha1(_site/css/style.css)[:8]` locally and compare
it against the `?v=` the live HTML references. Equal means live; different
means the deploy has not landed, whatever the run says.

## A cached 304 took the homepage down for a week (2 Oct 2026)

Owner: *"is the website live? I can access it, but in incognito it doesnt
load."* It was live, and the homepage was genuinely broken for everyone who
had never visited: SiteGround's proxy cache was serving a **bodyless 304** for
`/`.

```
HTTP/2 304
last-modified: Fri, 25 Sep 2026 20:28:45 GMT
x-proxy-cache: HIT
```

A 304 means "use your cached copy" and carries no HTML. A returning browser
revalidates and renders from its own cache, which is why the owner saw a normal
site; an incognito window has nothing to fall back on and paints nothing.

**How it was pinned down, and how to do it again in two minutes:**

- **Only `/` was affected.** `/pakalpojumi/`, `/blogs/`, `/meta-reklamas-kurss/`,
  `/sazinies/` and the CSS all answered 200. One poisoned entry, not an outage.
- **The same URL with a junk query returned 200 and the full 66 KB.** A query
  string changes the cache key, so it bypasses the stored object: that is the
  one-command proof that the origin is healthy and the cache is the fault.

```bash
curl -sS -o /dev/null -w "%{http_code}\n" https://marketingaskola.lv/
```

**Do not trust `curl` from the dev Mac to check production.** SiteGround's bot
challenge is per IP and it challenged this machine on 4 Oct 2026 after two days
of automated fetching at the site - the uptime tests, the cache diagnosis, the
verification loops. A challenged request answers `202` with a 168-byte robot
page and `sg-captcha: challenge`, which reads exactly like an empty or broken
site and briefly produced the wrong conclusion that a good deploy had shipped
nothing. The two checks that stay honest: the deploy's **Verify the upload over
SSH** step, which compares the server's `css/style.css` md5 against the build,
and a real browser (the pane passes the challenge like any browser does).

**The fix is the cache flush**, which is the deploy's own last-but-two step:
`gh workflow run deploy.yml -f target=siteground`, or the Site Tools CLI line
in `deploy.yml` if you have the SSH user. Nothing in this repo can cause or
prevent it - no origin is asked to emit a 304 to an unconditional GET - so if
it recurs it is a SiteGround support ticket.

## Repaired links (were broken on the old WordPress site too)

All links that 404'd on the live WordPress site have been repointed (19 Aug
2026, redesign pass): `/meta-reklamas-kursi/` → `/meta-reklamas-kurss/`,
`/7-padomi-marketinga-strategijas-izstrade/` → `/marketinga-strategijas-izstrade/`
(301 live), `/padzilinats-seo-kurss/` and
`/digitala-marketinga-strategija-vaditajiem/` → `/digitala-marketinga-kursi/`,
`/improvizacija-un-izklaide/` →
`/video-reklama/`. If the owner ever creates those pages, point the links back.

## Migration pipeline (only needed if re-importing from WordPress)

```bash
node tools/extract-wordpress.mjs <mirror-dir> <extract-dir>  # Divi HTML -> outlines/markdown
node tools/generate-pages.mjs <extract-dir> [slug]           # outlines -> src/ + image download
```

Generated files are the source of truth afterwards — hand edits live in
`src/`, and regenerating a page overwrites them (the homepage blog section
was hand-patched after generation, for example).
