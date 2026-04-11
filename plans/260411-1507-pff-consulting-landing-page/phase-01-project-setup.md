# Phase 1: Project Setup & Configuration

## Context Links
- [Design Guidelines](../../docs/design-guidelines.md)
- [Plan Overview](./plan.md)

## Overview
- **Priority**: P1
- **Status**: Complete
- **Effort**: 1h
- Initialize Astro project, install Tailwind CSS v4, configure fonts and project structure.

## Requirements
- Astro 5.x with SSG output (no adapter needed for static)
- Tailwind CSS 4.x via `@tailwindcss/vite` plugin (NOT `@astrojs/tailwind` — deprecated)
- Google Fonts: Manrope + Be Vietnam Pro via `<link>` tags (NOT `@import`)
- Lucide Icons: `@lucide/astro` package
- Clean project structure per plan.md

## Files to Create
- `package.json` — project deps
- `astro.config.mjs` — Astro config (no adapter for SSG)
- `src/styles/global.css` — Tailwind v4 `@theme` config, CSS variables, resets, animations
- `public/favicon.svg` — simple PFF favicon
- `tsconfig.json` — TypeScript config

## Implementation Steps

1. Initialize Astro project: `npm create astro@latest . -- --template minimal --no-install`
2. Install dependencies:
   ```
   npm install astro tailwindcss @tailwindcss/vite
   npm install @lucide/astro
   ```
3. Configure `astro.config.mjs`:
   - Add `@tailwindcss/vite` as Vite plugin (NOT `@astrojs/tailwind`)
   - Set `output: 'static'` (default, no adapter)
   - Set `site` URL placeholder
   ```js
   import { defineConfig } from 'astro/config';
   import tailwindcss from '@tailwindcss/vite';
   export default defineConfig({
     site: 'https://pffconsulting.com',
     vite: { plugins: [tailwindcss()] }
   });
   ```
4. Configure `src/styles/global.css` with Tailwind v4 CSS-first approach:
   - `@import "tailwindcss";`
   - `@theme` block with custom colors, fonts, radii, shadows from design guidelines
   - Base resets and custom utility classes
   - `.reveal` animation classes (Intersection Observer)
   - Scroll behavior
   - **No tailwind.config.mjs** — Tailwind v4 uses CSS-only config
5. Create `public/favicon.svg` — minimal PFF logo mark
6. Verify: `npm run dev` starts without errors

## Key Note: Tailwind v4 Migration
- NO `tailwind.config.mjs` file — all config in CSS `@theme` block
- NO `@astrojs/tailwind` — use `@tailwindcss/vite` plugin directly
- Design tokens go in `@theme {}` inside global.css
- Example:
  ```css
  @import "tailwindcss";
  @theme {
    --color-navy: #0F1F3F;
    --color-gold: #D4AF37;
    --color-warm-gray: #F5F3F0;
    --font-heading: 'Manrope', sans-serif;
    --font-body: 'Be Vietnam Pro', sans-serif;
  }
  ```

## Todo List
- [x] Initialize Astro project
- [x] Install dependencies (tailwindcss, @tailwindcss/vite, @lucide/astro)
- [x] Configure astro.config.mjs with Vite plugin
- [x] Create global.css with @theme tokens and animations
- [x] Create favicon
- [x] Verify dev server runs

## Success Criteria
- `npm run dev` starts clean on localhost
- Tailwind classes compile correctly (e.g., `bg-navy`, `text-gold`)
- Google Fonts load in browser via `<link>` tags
- No TypeScript/build errors
