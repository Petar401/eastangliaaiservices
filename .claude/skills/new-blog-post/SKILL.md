---
name: new-blog-post
description: Publish a new blog post on the shared layout and add it to sitemap.xml, blog/index.html, llms.txt and llms-full.txt so the blog-list CI check passes.
disable-model-invocation: true
argument-hint: "<topic or working title>"
---

# New blog post

Topic: $ARGUMENTS

Ask the user for anything missing before writing: the topic, the angle, the target search phrase, the category (`article:section`), and any sources they want cited. Write in British English (en-GB). Write for East Anglian small-business owners. Make claims only you can back with a linked source.

## 1. Create the page
- Pick a slug: `blog/<topic>-east-anglia.html` (lowercase, hyphens).
- Copy the structure of the newest post in `blog/` (compare `article:published_time`). Keep these unchanged:
  - the `<meta http-equiv="Content-Security-Policy">` line, copied **exactly**
  - the referrer meta, the consent-mode `<script>`, the gtag loader, `/assets/consent.js` and `/assets/site.js`
  - the font preloads, `/assets/fonts.css` and `/assets/site.css`
  - the shared header and nav, the `<main id="main">` / `<article class="article-wrap">` wrapper, and the shared footer
- Update every per-page value:
  - `<title>` (≤ 60 characters) and meta description (≤ 155 characters)
  - keywords and canonical
  - `og:*`, `twitter:*` and `article:published_time` / `article:modified_time` (today)
  - the JSON-LD `BlogPosting` (headline, description, image, datePublished, dateModified, `mainEntityOfPage`, about)
  - the `BreadcrumbList`
  - a `FAQPage` when the post ends with FAQs; its questions must match the visible FAQ text
- Use exactly one `<h1>`. Link to at least one relevant service page (for example `/ai-training.html`) and include a call to action to the enquiry form.

## 2. Hero image
Make the trio `blog/<name>.svg`, `.jpg` and `.webp` at 2400×1350, the same as the existing posts:
1. Write the SVG by hand, in the style of the existing SVGs in `blog/`.
2. Rasterise it with the preinstalled Playwright (Chromium) to PNG.
3. Convert it to JPG and WebP. Use Python Pillow if it is available; otherwise tell the user which conversion is still needed.

## 3. Add the post to the four lists (CI fails if one is missed)
1. **`blog/index.html`**:
   - add a `blog-card` link at the top of the cards, newest first, in the same markup as the existing cards
   - add a `BlogPosting` entry at the start of the `blogPost` array in the `Blog` JSON-LD
2. **`sitemap.xml`**: add a `<url>` with `<loc>` and today's `<lastmod>`, and update the `/blog/` lastmod too.
3. **`llms.txt`**: add `- [Title](full URL): one-sentence summary` at the top of the blog section.
4. **`llms-full.txt`**: add the full URL to the blog URL list, plus a summary paragraph where the other posts have one.

## 4. Check
```bash
python3 scripts/check-blog-lists.py
npx --yes html-validate@9 blog/<slug>.html blog/index.html
```
Both must pass. Then validate every JSON-LD block by parsing it with `python3 -c 'import json,sys; json.loads(...)'`. Finally, report the new URL and the list of files changed.
