# Phase 2: Global Layout & Navigation

## Context Links
- [Design Guidelines](../../docs/design-guidelines.md)
- [Wireframe](../../docs/wireframe/index.html)
- [Plan Overview](./plan.md)

## Overview
- **Priority**: P1
- **Status**: Complete
- **Effort**: 1.5h
- Create base layout, navbar, and footer components. These wrap all pages.

## Files to Create
- `src/layouts/base-layout.astro` — HTML shell with head, fonts, meta, slots
- `src/components/navbar.astro` — Fixed navbar with mobile menu
- `src/components/footer.astro` — 4-column footer with social SVG icons

## Implementation Steps

### base-layout.astro
1. HTML lang="vi", charset UTF-8, viewport meta
2. Google Fonts via `<link>` tags (NOT CSS `@import` — avoids render-blocking):
   - Preconnect to `fonts.googleapis.com` and `fonts.gstatic.com`
   - Stylesheet link with `display=swap`
3. Import global.css
4. Props: `title`, `description` for SEO
5. `<slot />` for page content
6. Include Navbar at top, Footer at bottom
7. Intersection Observer script for `.reveal` animations
8. Skip-to-content link for accessibility

### navbar.astro
Reference wireframe navbar section:
1. Fixed position, navy bg, z-100
2. Logo: "PFF" + gold "Consulting" text
3. Nav links: Dịch vụ, Về chúng tôi, Đội ngũ, Liên hệ (anchor links)
4. Gold CTA button: "Đặt Lịch Tư Vấn"
5. Mobile: hamburger toggle, slide-down menu (close on Escape key + outside click)
6. Scroll effect: add shadow class on scroll >20px
7. Smooth scroll offset for fixed navbar height
8. Keyboard navigation support for menu items

### footer.astro
Reference wireframe footer section:
1. Navy bg, 4-column grid (brand, Dịch vụ, Công ty, Hỗ trợ)
2. Logo: "PFF Consulting" matching navbar
3. Brand description paragraph
4. Social icons: Facebook, LinkedIn, Youtube — inline SVGs (white fill, gold on hover)
5. Footer columns: service links, company links, support links
6. Bottom bar: copyright "2026 PFF Consulting"
7. Responsive: stack to 1 column on mobile

## Todo List
- [x] Create base-layout.astro with head and slot
- [x] Create navbar.astro with mobile menu
- [x] Create footer.astro with social SVG icons
- [x] Add Intersection Observer script for scroll reveals
- [x] Verify layout renders correctly on mobile and desktop

## Success Criteria
- Navbar fixed at top, logo displays "PFF Consulting"
- Mobile hamburger menu toggles correctly
- Navbar adds shadow on scroll
- Footer renders 4 columns on desktop, stacks on mobile
- Social icons visible with white color, gold on hover
- Anchor links scroll smoothly to sections
