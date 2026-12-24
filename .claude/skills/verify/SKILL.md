---
name: verify
description: Prove a marketingaskola.lv change works before calling it done. Use before every PR, merge or "it's live" claim.
---
1. `npm run build`, then `npm run check`. Forms changed: `npm run test:forms`. Menu changed: `npm run test:nav`. Layout changed: `npm run test:mobile`.
2. Look at the changed pages (`npm run serve`) at 1440 and 390 px wide in screenshots: overflow, cut text, wrong image. Never submit a form to the live endpoint as a test.
3. Latvian text changed: it has been through the `latvian-writing` skill, and `node tools/dedash.mjs --check` is clean.
4. After merging, if the deploy is red, check which step failed (`docs/notes/deploy-ops.md`): the site has often shipped anyway. Then run `npm run check:live` and look at the live page.
5. Report the full address and screenshots. Say plainly what was not checked.
