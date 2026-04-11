# Code Review: PFF Consulting Landing Page

**Date:** 2026-04-11
**Reviewer:** code-reviewer
**Stack:** Astro 6.1 + Tailwind CSS 4.2 + Lucide Icons

---

## Scope

- **Files:** 15 (pages, layouts, components, styles, config, public assets)
- **Focus:** Accessibility, SEO, responsive design, code quality, security
- **Build:** Passes cleanly (938ms, 1 page)

---

## Overall Assessment

Well-structured Astro static site with clean component separation, correct Tailwind v4 `@theme` usage, proper Vietnamese `lang="vi"` attribute, and good SEO fundamentals. Several issues found ranging from a **critical** unresolved Formspree placeholder to accessibility gaps and minor code quality items.

---

## Critical Issues

### 1. Formspree action URL contains placeholder `{FORM_ID}` (BLOCKING)

**File:** `src/components/contact-section.astro:40`

```html
action="https://formspree.io/f/{FORM_ID}"
```

This is a literal placeholder string, not a real Formspree endpoint. Every form submission will POST to a non-existent URL and fail silently (the fetch will return a non-200 response, showing the generic error message). The user has no way to contact the business through the website.

**Fix:** Replace `{FORM_ID}` with the actual Formspree form ID or make it an environment variable:
```astro
---
const formAction = import.meta.env.PUBLIC_FORMSPREE_ID
  ? `https://formspree.io/f/${import.meta.env.PUBLIC_FORMSPREE_ID}`
  : '#';
---
<form action={formAction} ...>
```

### 2. Smooth scroll handler prevents `href="#"` navigation across entire page

**File:** `src/components/navbar.astro:82-94`

```js
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function(e) {
    e.preventDefault();
    ...
  });
});
```

This attaches to **all** anchor links starting with `#` on the entire page, not just navbar links. That includes every `href="#"` placeholder link in the footer (12 links), the logo links, and the social media links. When a user clicks any footer service/company/support link, `e.preventDefault()` fires, `document.querySelector('#')` returns null, and nothing happens. The user gets zero feedback.

**Fix:** Scope the selector to only target real section anchors, or filter out `href="#"`:
```js
document.querySelectorAll('a[href^="#"][href!="#"]').forEach(...)
```
Or scope to nav + CTA links only.

---

## High Priority

### 3. Mobile menu lacks focus trap and focus management

**File:** `src/components/navbar.astro`

When the mobile menu opens, focus stays on the hamburger button. Keyboard users can tab past the menu into hidden page content. When pressing Escape, focus is not returned to the toggle button.

**Fix:**
- After opening: `mobileMenu.querySelector('a')?.focus()` to move focus into menu
- After closing (Escape or link click): `mobileToggle?.focus()` to return focus
- Add `aria-controls="mobile-menu"` on the toggle button
- Consider `inert` attribute on `<main>` when menu is open

### 4. Missing `og:image` meta tag

**File:** `src/layouts/base-layout.astro`

Open Graph without `og:image` means social shares on Facebook, LinkedIn, Zalo (important for Vietnamese market) will show a blank or random preview. For a consulting firm, this significantly impacts credibility.

**Fix:** Add an `og:image` meta tag pointing to a branded social card image (recommended 1200x630px).

### 5. Heading hierarchy skip in hero section

**File:** `src/components/hero-section.astro:12`

The hero has `<h1>`, then the trust-bar section has no heading, then services has `<h2>`. This is correct. However, inside the glassmorphic grid cards, the service labels use `<span>` elements. This is fine semantically. No issue here.

**Actual issue — process section heading mismatch:**
The process section uses `id="about"` but the content is about the process/workflow, not "About Us". The navbar link says "Ve chung toi" (About Us) pointing to `#about`, but lands on the process steps. This is a UX/content mismatch that could confuse users.

### 6. Contact form button loses icon SVG dimensions on re-render

**File:** `src/components/contact-section.astro:112`

After form submission (success or error), `submitBtn.innerHTML` replaces the original Lucide icon with a raw SVG that uses Tailwind classes `w-4 h-4` inside an `innerHTML` string. These Tailwind classes may not be included in the build output if they are only referenced inside a JS string (Tailwind scans template files but inline JS strings can be missed by the content scanner).

**Fix:** Store the original `innerHTML` before submit and restore it in `finally`:
```js
const originalHTML = submitBtn.innerHTML;
// ... in finally:
submitBtn.innerHTML = originalHTML;
```

### 7. `prefers-reduced-motion` partially respected

**File:** `src/styles/global.css:113-119`

The CSS correctly disables `.reveal` animations for `prefers-reduced-motion: reduce`. However, hover animations (`hover:-translate-y-1`, `hover:-translate-y-px`, `hover:-translate-y-[3px]`) on cards, buttons, and hero grid items are NOT disabled. These can cause discomfort for motion-sensitive users.

**Fix:** Add within the reduced-motion media query:
```css
@media (prefers-reduced-motion: reduce) {
  * {
    transition-duration: 0.01ms !important;
  }
}
```

---

## Medium Priority

### 8. Google Fonts loaded render-blocking

**File:** `src/layouts/base-layout.astro:38-40`

The Google Fonts `<link>` is render-blocking. On slow connections (common in Vietnam outside major cities), this delays First Contentful Paint.

**Fix:** Use `font-display: swap` (already in the URL via `&display=swap`, which is good) but also consider adding `rel="preload"` or using `@fontsource` packages for self-hosted fonts to eliminate the external dependency.

### 9. No `404.astro` page

Only `index.astro` exists in `src/pages/`. Any mistyped URL serves the default Astro 404. For a professional consulting site, a branded 404 page improves credibility.

### 10. Footer links all point to `#` placeholder

**File:** `src/components/footer.astro`

All 12 footer links (services, company, support columns) use `href="#"`. Combined with issue #2, clicking any of these does nothing. Even without the JS issue, scrolling to top on click is bad UX.

**Fix:** Either link to the actual sections (`#services`, `#team`, `#contact`) or remove the links and use plain text until real pages exist.

### 11. JSON-LD `url` and `email` domain mismatch

**File:** `src/layouts/base-layout.astro:47,55`

- `"url": "https://pffconsulting.com"` (no TLD variant)
- `"email": "info@pffconsulting.vn"` (`.vn` domain)

The site URL is `.com` but the email is `.vn`. This is not technically wrong (businesses can use different domains), but inconsistency in structured data may confuse search engines. Verify this is intentional.

### 12. Team section `reveal-delay` generates invalid class for index 3

**File:** `src/components/team-section.astro:22`

```astro
i > 0 && `reveal-delay-${i}`
```

For `i=3`, this generates `reveal-delay-3` which is defined in CSS. For `i=1` and `i=2`, same. All valid. No issue here actually — CSS defines delays 1-3 and the 4 cards use indices 0-3, so delay-3 is the max.

### 13. Testimonials section missing `id` attribute

**File:** `src/components/testimonials-section.astro:29`

The section has no `id`. While no nav link points to it directly, having an `id` is good practice for deep linking and analytics.

### 14. `border-white/18` and `border-white/8` — fractional opacity values

**File:** `src/components/hero-section.astro:32`, `src/components/testimonials-section.astro:53`

`border-white/18` means 18% opacity. In Tailwind v4, arbitrary opacity values work, but `18` is unusual (not a standard step). This is fine functionally but inconsistent with the 5/10/15/20 scale used elsewhere.

---

## Low Priority

### 15. Logo `href="#"` is not accessible

**Files:** `src/components/navbar.astro:6`, `src/components/footer.astro:9`

The logo links point to `#`. For a single-page site this is acceptable, but adding `aria-label="PFF Consulting - Trang chủ"` would improve screen reader experience.

### 16. Inline SVGs in footer lack `aria-hidden="true"`

**File:** `src/components/footer.astro:18-24`

Social media icons have `aria-label` on the parent `<a>` tag (good), but the `<svg>` elements inside lack `aria-hidden="true"`. Screen readers may attempt to announce the SVG content.

### 17. `scroll-behavior: smooth` in CSS + JS smooth scroll = redundant

**File:** `src/styles/global.css:37` and `src/components/navbar.astro:91`

CSS `scroll-behavior: smooth` on `html` already enables smooth scrolling for anchor navigation. The JS handler adds `behavior: 'smooth'` again. The JS is needed for the offset calculation, but the CSS smooth scroll will also fire for any native anchor clicks not intercepted by JS (which currently there are none since all are intercepted).

### 18. `crossorigin` attribute without value on preconnect

**File:** `src/layouts/base-layout.astro:39`

```html
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
```

This is correct for Google Fonts (anonymous CORS). No action needed — just noting for completeness.

---

## Positive Observations

1. **Skip-to-content link** — properly implemented with focus-visible behavior
2. **`lang="vi"`** — correct language attribute for Vietnamese content
3. **`prefers-reduced-motion`** — CSS reveals respect motion preferences (partial — see #7)
4. **Honeypot spam field** — Formspree `_gotcha` field with proper `display:none`, `tabindex="-1"`, `autocomplete="off"`
5. **JSON-LD structured data** — proper Organization schema with address
6. **Semantic HTML** — correct use of `<nav>`, `<main>`, `<section>`, `<footer>`
7. **Component architecture** — clean separation, no prop drilling, static rendering
8. **Tailwind v4 @theme** — properly using the new theme configuration syntax
9. **Build performance** — sub-1-second build, zero warnings
10. **Escape key handling** — mobile menu closes on Escape
11. **Font choice** — Be Vietnam Pro supports Vietnamese diacritics natively

---

## Recommended Actions (Priority Order)

1. **[CRITICAL]** Replace `{FORM_ID}` with real Formspree endpoint or env var
2. **[HIGH]** Fix smooth scroll selector to exclude `href="#"` links
3. **[HIGH]** Add focus management to mobile menu (focus trap + return focus)
4. **[HIGH]** Add `og:image` meta tag for social sharing
5. **[HIGH]** Store and restore submit button `innerHTML` instead of hardcoding SVG in JS
6. **[MEDIUM]** Fix `#about` ID to match content (rename to `#process` or add a real about section)
7. **[MEDIUM]** Replace footer `#` links with section anchors or plain text
8. **[MEDIUM]** Add branded 404 page
9. **[LOW]** Add `aria-hidden="true"` to footer social SVGs
10. **[LOW]** Add `aria-label` to logo links

---

## Metrics

| Metric | Value |
|--------|-------|
| Build status | Pass (938ms) |
| Pages | 1 |
| Components | 9 |
| Linting issues | 0 (Astro build clean) |
| Critical issues | 2 |
| High priority | 5 |
| Medium priority | 5 |
| Low priority | 4 |

---

## Unresolved Questions

1. Is the domain mismatch between `pffconsulting.com` (site URL) and `pffconsulting.vn` (email) intentional?
2. Is the `#about` ID intentionally pointing to the process section, or should there be a separate about section?
3. What is the actual Formspree form ID to use?
4. Are the footer links (Blog, Tuyen dung, FAQ, Privacy Policy, Terms) planned as future pages or should they be removed?
