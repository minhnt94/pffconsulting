# Red Team Report

## Critical Issues (must fix before implementation)

1. **Tailwind v4 integration is fundamentally wrong.** Plan specifies `@astrojs/tailwind` + `tailwind.config.mjs` -- both deprecated/wrong for Tailwind 4.x. Tailwind v4 uses CSS-first config via `@theme` directive and `@tailwindcss/vite` plugin. The `@astrojs/tailwind` integration is deprecated and does NOT support Tailwind 4. Fix: use `@tailwindcss/vite` in `astro.config.mjs` vite plugins, move all design tokens to CSS `@theme` block, delete `tailwind.config.mjs` entirely.

2. **Wrong Lucide package name.** Plan says `npm install -D lucide-astro` -- that package is deprecated. Correct package is `@lucide/astro`. Will fail at import time or produce warnings.

3. **Astro Vercel adapter mismatched with SSG.** Plan says "static output" but also installs `@astrojs/vercel` adapter. For pure SSG (`output: 'static'`), no adapter is needed -- Astro builds static HTML by default. The Vercel adapter is for SSR/hybrid. Either drop the adapter (recommended for a simple landing page) or set `output: 'hybrid'`/`'server'`. Current config will cause confusion or build warnings.

## Warnings (should address)

4. **Google Fonts via `@import` in CSS blocks rendering.** Plan step 5 says "Google Fonts @import" in global.css. This is render-blocking. The wireframe correctly uses `<link>` with `preconnect`. Plan should use `<link>` tags in base-layout.astro `<head>`, NOT CSS `@import`.

5. **No CSRF/spam protection on Formspree form.** Plan relies on native HTML form submission with no honeypot, reCAPTCHA, or Formspree's built-in anti-spam config. A public form with 50/month free tier will get eaten by bots. Add: Formspree `_gotcha` honeypot field or enable reCAPTCHA in Formspree dashboard.

6. **No form success/error UX.** Plan says "native HTML form submission to Formspree" with no mention of success state, error handling, or redirect. User submits form and gets redirected to Formspree's generic thank-you page (off-brand). Need either: (a) Formspree `_next` redirect param back to site, or (b) JS fetch submission with inline success message.

7. **Contact form missing phone/company field.** Wireframe form has name + email + message. For a B2B consulting firm, no phone number or company name field is a conversion gap. Consider adding company field at minimum.

8. **No accessibility testing in plan.** Plan targets Lighthouse 90+ accessibility but no steps address: skip-to-content link, aria-labels on interactive elements, focus management for mobile menu, keyboard navigation, color contrast validation for gold-on-navy. The wireframe's mobile menu has no focus trap.

9. **Mobile menu lacks close-on-outside-click and escape key.** Wireframe JS only closes on link click. Plan doesn't mention fixing this. Accessibility and UX gap.

10. **Design guidelines say icon library is Lucide via CDN (`unpkg.com/lucide`).** Plan uses `@lucide/astro` (component-based). These are different APIs -- wireframe uses `data-lucide` attributes + `lucide.createIcons()` runtime call, while Astro components are build-time. Implementer must translate all `<i data-lucide="...">` to `<Calculator />` component imports. Not called out anywhere.

## Observations (nice to know)

11. **Effort estimate of 2h for Phase 3 (7 components) is aggressive.** Hero alone with glassmorphic grid, radial accents, responsive breakpoints, and animation is ~45min. Realistic: 3-4h for all sections with proper wireframe fidelity.

12. **No image assets planned.** Team section has placeholder avatars, hero has no imagery. Fine for MVP but the plan doesn't acknowledge this is a placeholder approach or plan for future real photos.

13. **`robots.txt` hardcodes `pffconsulting.com`.** If deploying to Vercel preview URL first, sitemap URL will be wrong. Should use env-based site URL or defer robots.txt until custom domain is live.

14. **No 404 page.** Single-page site but Vercel will serve default 404 for any non-root path. Quick win: add `src/pages/404.astro`.

15. **Section ID mismatch.** Wireframe uses `id="about"` on the Process section, but navbar link is "Ve chung toi" (About us). Plan Phase 3 doesn't document this mapping -- the process section serves as the "about" anchor. Easy to miss.

16. **Wireframe CTA text inconsistency.** Navbar CTA says "Tu Van Mien Phi" but hero CTA says "Dat Lich Tu Van Mien Phi". Plan Phase 2 uses a third variant: "Dat Lich Tu Van". Should standardize.

## Verdict: PASS_WITH_CONDITIONS

Items 1-3 are **blocking** -- the build will fail or produce wrong output with current dependency/config instructions. Fix these before starting implementation. Items 4-10 are important UX/security gaps that should be addressed in plan revisions.
