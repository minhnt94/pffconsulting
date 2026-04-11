---
title: "PFF Consulting Landing Page"
description: "Professional consulting landing page with Astro + Tailwind CSS for Finance, Legal, and Technology services"
status: complete
priority: P1
effort: 6h
branch: main
tags: [frontend, landing-page, astro]
blockedBy: []
blocks: []
created: 2026-04-11
completed: 2026-04-11
---

# PFF Consulting Landing Page

## Overview

Build a professional, responsive landing page for PFF Consulting using Astro + Tailwind CSS. Three service domains: Finance/Accounting, Legal, Technology. Vietnamese language. Corporate modern design (navy + gold). Deploy on Vercel free tier.

## Key References

- Design: `docs/design-guidelines.md`
- Wireframe: `docs/wireframe/index.html`
- Research: `plans/reports/researcher-260411-1507-*.md`

## Tech Stack

- **Framework**: Astro 5.x (SSG, no adapter needed)
- **Styling**: Tailwind CSS 4.x via `@tailwindcss/vite` (CSS-first config, no tailwind.config.mjs)
- **Fonts**: Manrope + Be Vietnam Pro (Google Fonts, `<link>` tags)
- **Icons**: `@lucide/astro` (build-time component imports)
- **Form**: Formspree (free tier) with honeypot spam protection
- **Deploy**: Vercel (static output, no adapter)

## Phases

| Phase | Name | Status | Progress |
|-------|------|--------|----------|
| 1 | [Project Setup & Configuration](./phase-01-project-setup.md) | Complete | 100% |
| 2 | [Global Layout & Navigation](./phase-02-layout-and-navigation.md) | Complete | 100% |
| 3 | [Landing Page Sections](./phase-03-landing-page-sections.md) | Complete | 100% |
| 4 | [Contact Form & Formspree](./phase-04-contact-form.md) | Complete | 100% |
| 5 | [SEO, Performance & Deployment](./phase-05-seo-and-deployment.md) | Complete | 100% |

**Overall Progress: 100% | All phases complete, build succeeds, ready for deployment**

## Dependencies

- Node.js 18+ installed
- Formspree account (free) for contact form
- Vercel account (free) for deployment

## Project Structure

```
src/
├── layouts/
│   └── base-layout.astro
├── components/
│   ├── navbar.astro
│   ├── hero-section.astro
│   ├── trust-bar-section.astro
│   ├── services-section.astro
│   ├── process-section.astro
│   ├── team-section.astro
│   ├── testimonials-section.astro
│   ├── contact-section.astro
│   └── footer.astro
├── styles/
│   └── global.css
├── pages/
│   └── index.astro
public/
├── favicon.svg
astro.config.mjs
tailwind.config.mjs
```
