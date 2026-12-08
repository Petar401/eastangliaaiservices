---
name: search-console-review
description: Analyse Google Search Console CSV exports (queries and pages) and turn them into a prioritised list of SEO fixes for this site. Use when the user shares Search Console data or asks what to improve for search.
argument-hint: "[path to export folder, default gsc/]"
---

# Search Console review (free, no connector)

The site has no Search Console connector, so this works from the free CSV export.

## Getting the data (tell the user if it isn't there yet)
1. Go to Search Console → **Performance** → **Search results**.
2. Set the date range to the last 3 months and tick all four metrics.
3. Click **Export** → **Download CSV**. This gives a zip containing `Queries.csv`, `Pages.csv`, `Countries.csv`, `Devices.csv` and others.
4. Unzip it into `gsc/` at the repo root (git ignores that folder) or attach the files in chat.

Data folder: ${ARGUMENTS:-gsc/}

## Analysis (use Python with the csv module; no installs needed)
Load `Queries.csv` and `Pages.csv`. Columns: Top queries/pages, Clicks, Impressions, CTR, Position.

1. **Quick wins: high impressions, low CTR.** Pages and queries with impressions above the median and CTR below 2%, ranking in positions 1–10. Fix: rewrite `<title>`, the meta description and the `og:` and `twitter:` titles in the matching HTML file.
2. **Striking distance: positions 5–20.** For each query, find the page that ranks for it. Fix:
   - add a section, an FAQ (also in the `FAQPage` JSON-LD) or internal links from related pages using the query wording
3. **Content gaps.** Queries with impressions but no page that really answers them. Propose a blog post (the `/new-blog-post` skill) or a section on an existing service or location page.
4. **Local intent.** Queries containing Norwich, Ipswich, Cambridge, Norfolk, Suffolk, Essex or "near me". Check that the matching location page (`ai-consultant-norwich.html`, `ai-consultant-ipswich.html`, `ai-automation-cambridge.html`) targets them.
5. **Losers.** If two exports from different periods are provided, list the pages whose clicks fell more than 30%.

## Output
- A table of the top 10 actions, ordered by expected clicks gained. For each action give the file, the exact change and the evidence (impressions, CTR, position).
- Ask the user which actions to apply. Then make the edits; the html-validate hook checks each page.

Don't paste raw query lists into commits or public pages.
