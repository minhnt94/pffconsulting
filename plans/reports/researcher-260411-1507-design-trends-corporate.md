# Corporate Consulting Website Design Trends 2025–2026

## Color Palettes (Hex Codes)

**Primary Palette (Professional + Warm):**
- Navy Primary: `#0F1F3F` (depth, trust)
- Accent Gold: `#D4AF37` (luxury, success)
- Warm Gray: `#F5F3F0` (approachability)
- Text: `#1A1A1A` (readability)

**Secondary Palette (Modern Consulting):**
- Deep Blue: `#1E3A5F` (corporate authority)
- Teal Accent: `#2E8B9E` (innovation)
- Soft Cream: `#FEFDFB` (warmth)
- Charcoal: `#2D2D2D` (contrast)

**Psychology:** Shift from cold corporate blues (2020–24) to warm, sophisticated palettes. Navy + gold = quiet confidence; neutrals + strategic accent = modern professional.

---

## Typography (Google Fonts for Vietnamese)

**Recommended Pairings (Vietnamese Support Verified):**

| Use Case | Heading | Body | Why |
|----------|---------|------|-----|
| Finance/Legal | Manrope (600) | Be Vietnam Pro (400) | Geometric clarity + refined Vietnamese diacritics |
| Tech Services | Plus Jakarta Sans (700) | Lora (400) | Modern sans + elegant serif for authority |
| General Consulting | Montserrat (700) | Lora (400) | Trusted pairing; classic + fresh |

**Font Stack Examples:**
- Headings: `Manrope, 'Be Vietnam Pro', sans-serif` (line-height: 1.2)
- Body: `Be Vietnam Pro, system-ui` (line-height: 1.6, 16–18px desktop, 14–16px mobile)

**Critical:** Use full `Latin + Vietnamese` subset in `@import`. `Be Vietnam Pro` is Neo Grotesk—best for Vietnamese diacritical support among Google Fonts.

---

## Layout Trends

**Bento Grid (Modular Layout)**
- 67% of top SaaS sites now use bento-style sections
- Best for multi-service consulting: large tiles (hero features) + small tiles (CTAs, secondary info)
- Spacing: 12–24px gaps between cards (consistent rhythm)
- CSS Grid: 12-column base with variable spans

**Section Structure (5–7 Block Homepage):**
1. Hero (asymmetrical, custom illustration, one CTA)
2. Problem Statement (full-width)
3. Services (accordion or bento grid)
4. Solution/Process (bento grid)
5. Social Proof (case studies, testimonials)
6. Multi-Service Reinforcement (secondary hero if needed)
7. CTA Footer

**Pattern:** Primary hero only; avoid multiple decision points.

---

## Animation Patterns

**Scroll-Triggered Reveals:**
- Fade + slide on scroll (most professional)
- Stagger animations for bento tiles (100–200ms delays)
- CSS-only (Intersection Observer API or scroll-driven CSS animations)

**Parallax (Measured Use):**
- Background–foreground depth (subtle, not distracting)
- Use for hero section only; avoid mid-content parallax (clutters)
- Performance: scroll-driven CSS animations preferred (no JavaScript blocking)

**Hover Micros:**
- Button states: color shift + 2–4% scale on hover (100ms transition)
- Card lift: 2–4px shadow on hover
- Link underline: expand from center (200ms cubic-bezier)

**Best Practice:** Animations must support `prefers-reduced-motion: reduce` query for accessibility.

---

## Icon Systems

**Recommended Libraries (2025):**
- **Iconoir** (1000+ icons, open-source, neutral style)
- **Remix Icon** (500+ icons, minimal, B2B-friendly)
- **Streamline HQ** (premium; finance/legal/tech collections curated)

**Usage Strategy:**
- Finance: cash, chart-up, lock icons (stroke: 1.5–2px)
- Legal: scale, briefcase, shield (solid or outlined)
- Technology: code, server, cloud icons
- Keep consistent stroke weight across all services

---

## Hero Section Patterns

**Multi-Service Consulting Hero:**
- Headline: Rotating/dynamic (3–4 outcomes per service)
- Example: "Strategy for [Finance/Legal/Tech] → [Specific Outcome]"
- Subheadline: Pain point statement (12–16 words)
- Single primary CTA + secondary link
- Asymmetrical layout: text left 60%, image/illustration right 40%
- Custom illustration > stock photography (differentiation)

**Visual Strategy:** Avoid generic stock; use branded custom graphics or minimalist illustrations.

---

## Responsive Considerations (Mobile-First)

**Breakpoints:**
- Mobile: 320–767px (single column, stacked bento)
- Tablet: 768–1024px (2-column grid for bento)
- Desktop: 1025px+ (3–4 column grid, full asymmetrical layout)

**Key Metrics:**
- 62.5% traffic is mobile; 74% return if mobile experience works
- 40% abandon pages loading >3 seconds (optimize images, fonts)
- Touch targets: minimum 48×48px (buttons, interactive elements)

**Typography Scaling:**
- Headings: 28px mobile → 42px desktop (variable fonts scale smoothly)
- Body: 16px mobile → 18px desktop
- Use viewport-relative units (`clamp()` CSS function) for fluid typography

**Performance:**
- Lazy-load images (Intersection Observer)
- Variable fonts reduce file sizes vs. multiple weights
- Subset fonts to Vietnamese + Latin only

---

## Implementation Priorities

1. **Immediate:** Define color palette (navy + accent), choose 2 Google Fonts with Vietnamese support (Manrope/Be Vietnam Pro or Montserrat/Lora)
2. **Next:** Prototype bento grid 3–4 service sections; design hero with custom illustration
3. **Refine:** Add scroll-triggered animations (fade-in on tiles), test mobile responsiveness
4. **Polish:** Implement icon system, refine hover micros, accessibility audit (WCAG 2.1 AA)

---

## Summary

Modern consulting sites (2025) balance **sophistication with warmth**. Navy + gold, warm neutrals, modular bento layouts, and measured animations project confidence without coldness. **Vietnamese-specific requirement:** Use `Be Vietnam Pro` (Neo Grotesk) or `Montserrat`; both fully support Vietnamese diacritics and project professionalism. Mobile-first design essential (62%+ traffic). Avoid multiple CTAs; custom illustrations outperform stock. Asymmetrical heroes + bento service sections + scroll reveals = current consulting standard.

---

## Unresolved Questions

- Specific consulting firm case studies using these palettes (no individual site color hex data found)
- Animation performance benchmarks for parallax on mobile devices
- Vietnamese-specific icon library recommendations (general libraries found; Vietnamese-curated not located)
