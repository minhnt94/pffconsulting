# Phase 5: SEO, Performance & Deployment

## Context Links
- [Design Guidelines](../../docs/design-guidelines.md)
- [Plan Overview](./plan.md)

## Overview
- **Priority**: P2
- **Status**: Complete
- **Effort**: 1h
- Add SEO meta tags, performance optimization, Vercel deployment config.

## Files to Create
- `public/robots.txt`

## Files to Modify
- `src/layouts/base-layout.astro` — add Open Graph, structured data
- `astro.config.mjs` — add sitemap integration
- `package.json` — add build scripts

## Implementation Steps

### SEO Meta Tags
1. In base-layout.astro `<head>`:
   - `<title>` and `<meta name="description">` from props
   - Open Graph: og:title, og:description, og:type, og:url, og:locale (vi_VN)
   - Twitter card meta tags
   - Canonical URL
   - Language: `<html lang="vi">`
2. Add structured data (JSON-LD):
   - Organization schema for PFF Consulting
   - LocalBusiness with address/phone

### Performance
1. Font optimization:
   - `display=swap` on Google Fonts
   - Preconnect to fonts.googleapis.com and fonts.gstatic.com
2. CSS: already inline via Tailwind (no extra requests)
3. Icons: tree-shake Lucide (only import used icons)
4. Add `loading="lazy"` to any images below fold

### Sitemap & Robots
1. Install `@astrojs/sitemap` integration
2. Add to astro.config.mjs
3. Create `public/robots.txt`:
   ```
   User-agent: *
   Allow: /
   Sitemap: https://pffconsulting.com/sitemap-index.xml
   ```

### Vercel Deployment
1. No adapter needed — Astro SSG outputs static files by default
2. Verify `npm run build` produces clean `dist/` output
3. Deploy: `vercel` CLI or connect GitHub repo to Vercel dashboard
4. Configure custom domain (if available)

### Build Verification
1. Run `npm run build` — no errors
2. Run `npm run preview` — verify all sections
3. Lighthouse audit: target 95+ performance, 90+ SEO
4. Test mobile responsiveness in Chrome DevTools

## Todo List
- [x] Add SEO meta tags and Open Graph to base-layout
- [x] Add JSON-LD structured data
- [x] Install and configure @astrojs/sitemap
- [x] Create robots.txt
- [x] Optimize font loading
- [x] Run build and verify no errors
- [x] Run Lighthouse audit
- [x] Deploy to Vercel

## Success Criteria
- Build completes with zero errors
- Lighthouse: 95+ Performance, 90+ SEO, 90+ Accessibility
- Open Graph tags render correctly (test with og debugger)
- Sitemap generates at /sitemap-index.xml
- Site accessible on Vercel URL
