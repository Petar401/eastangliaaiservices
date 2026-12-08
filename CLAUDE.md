# East Anglia AI Services website

Static site, hand-written HTML/CSS/JS, **no build step**, served from `main` on GitHub Pages (custom domain in `CNAME`). Vercel builds PR previews only. See `README.md` for the structure.

## Rules
- Shared layout lives in `assets/site.css`, `assets/site.js`, `assets/consent.js` and `assets/fonts.css`. Reuse them; don't copy styles into pages without a reason.
- Every page has its own `<meta http-equiv="Content-Security-Policy">`. A new third-party host must be added to the CSP on **every** page (and checked against `vercel.json`). The `site-consistency-checker` agent verifies this.
- Analytics stays consent-first: the GA4 consent default (all storage denied) comes before the gtag loader; Clarity loads only after Accept (`assets/consent.js`).
- British English (en-GB). Audience: small businesses in Norfolk, Suffolk, Cambridgeshire and Essex.
- Blog posts must be listed in `sitemap.xml`, `blog/index.html`, `llms.txt` and `llms-full.txt`. Use `/new-blog-post`.
- Internal docs (`docs/`, `audit/`, `scripts/`, `CLAUDE.md`) must stay excluded in `_config.yml` and `.vercelignore` so they aren't published.
- Never edit `CNAME`, the IndexNow key files (`<32 hex>.txt`) or `.github/workflows/indexnow.yml`. A hook blocks this.

## Checks (same as CI)
```bash
npx --yes html-validate@9 "**/*.html"
python3 scripts/check-blog-lists.py
```
Hooks in `.claude/settings.json` run html-validate on each edited page and the blog-list check before finishing.

## Screenshots / browser checks
Playwright and Chromium are preinstalled in cloud sessions (`require('playwright')`). Serve with `python3 -m http.server 8000`. Screenshot at 390×844 and 1366×768, and log console errors, which catch CSP violations. Save screenshots in the scratchpad, not the repo.

## Search data
There is no Search Console or GA4 connector. For search insights use `/search-console-review` with a CSV export placed in `gsc/` (git-ignored).
