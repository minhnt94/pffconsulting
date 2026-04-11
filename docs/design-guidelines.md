# PFF Consulting — Design Guidelines

## Brand Identity
- **Style**: Corporate Modern with Trust & Authority
- **Tone**: Professional, reliable, approachable
- **Target**: Vietnamese SMEs & Enterprises

## Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| `--navy` | `#0F1F3F` | Primary brand, headings, navbar bg, footer bg |
| `--navy-light` | `#1A3058` | Hover states on dark surfaces |
| `--gold` | `#D4AF37` | Accent, CTAs, highlights, icons on dark bg |
| `--gold-hover` | `#C4A030` | Gold button hover state |
| `--warm-gray` | `#F5F3F0` | Page background, alternating sections |
| `--white` | `#FFFFFF` | Cards, form inputs, content areas |
| `--text-primary` | `#1A1A1A` | Body text, headings on light bg |
| `--text-secondary` | `#4A5568` | Subtitles, descriptions, muted text |
| `--text-on-dark` | `#E8E6E3` | Body text on navy backgrounds |
| `--border` | `#E2E0DD` | Card borders, dividers |
| `--success` | `#059669` | Success states |
| `--error` | `#DC2626` | Error states, form validation |

**Rules**: Navy for authority, gold sparingly for emphasis (max 10-15% of visible area). Never gold text on white bg (fails contrast). Always test Vietnamese diacritics.

## Typography

**Fonts**: Manrope (headings, 600-700) + Be Vietnam Pro (body, 400-500). Both support Vietnamese.

```
Google Fonts URL:
https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600&family=Manrope:wght@600;700;800&display=swap
```

| Element | Font | Size (mobile/desktop) | Weight | Line Height | Letter Spacing |
|---------|------|-----------------------|--------|-------------|----------------|
| H1 | Manrope | 32px / 52px | 800 | 1.15 | -0.02em |
| H2 | Manrope | 26px / 40px | 700 | 1.2 | -0.01em |
| H3 | Manrope | 20px / 28px | 700 | 1.3 | 0 |
| H4 | Manrope | 18px / 22px | 600 | 1.3 | 0 |
| Body | Be Vietnam Pro | 15px / 16px | 400 | 1.6 | 0 |
| Body Bold | Be Vietnam Pro | 15px / 16px | 600 | 1.6 | 0 |
| Caption | Be Vietnam Pro | 13px / 14px | 400 | 1.5 | 0.01em |
| Nav Link | Be Vietnam Pro | 14px / 15px | 500 | 1 | 0.02em |
| Button | Be Vietnam Pro | 14px / 15px | 600 | 1 | 0.03em |
| Stat Number | Manrope | 36px / 48px | 800 | 1.1 | -0.02em |

## Spacing System (4px base)

| Token | Value | Usage |
|-------|-------|-------|
| `--space-1` | 4px | Icon padding, tight gaps |
| `--space-2` | 8px | Inline element gaps |
| `--space-3` | 12px | Small component padding |
| `--space-4` | 16px | Card inner padding (mobile), form gaps |
| `--space-6` | 24px | Card inner padding (desktop), section sub-gaps |
| `--space-8` | 32px | Component spacing |
| `--space-10` | 40px | Between components |
| `--space-12` | 48px | Section padding (mobile) |
| `--space-16` | 64px | Section padding (tablet) |
| `--space-20` | 80px | Section padding (desktop) |
| `--space-24` | 96px | Hero padding |

**Container**: max-width `1200px`, side padding `20px` (mobile) / `40px` (desktop).

## Border Radius

| Token | Value | Usage |
|-------|-------|-------|
| `--radius-sm` | 6px | Buttons, form inputs, badges |
| `--radius-md` | 10px | Cards, modals |
| `--radius-lg` | 16px | Hero visuals, feature images |
| `--radius-full` | 9999px | Avatars, pills |

## Shadows

| Token | Value | Usage |
|-------|-------|-------|
| `--shadow-sm` | `0 1px 3px rgba(15,31,63,0.06)` | Subtle card lift |
| `--shadow-md` | `0 4px 12px rgba(15,31,63,0.08)` | Cards at rest |
| `--shadow-lg` | `0 8px 30px rgba(15,31,63,0.12)` | Cards on hover, modals |
| `--shadow-gold` | `0 4px 20px rgba(212,175,55,0.25)` | Gold CTA button hover |

## Buttons

| Variant | Background | Text | Border | Hover |
|---------|-----------|------|--------|-------|
| Primary | `--gold` | `--navy` | none | `--gold-hover` + shadow-gold |
| Secondary | transparent | `--navy` | 2px `--navy` | bg `--navy`, text `--white` |
| Ghost | transparent | `--text-secondary` | none | text `--navy` |

- Padding: `14px 28px` (default), `12px 20px` (small)
- Border-radius: `--radius-sm`
- Transition: `all 200ms ease`
- Min touch target: 44x44px

## Card Component

- Background: `--white`
- Border: `1px solid --border`
- Border-radius: `--radius-md`
- Padding: `24px` (mobile) / `32px` (desktop)
- Shadow: `--shadow-md` at rest, `--shadow-lg` on hover
- Transition: `transform 200ms ease, box-shadow 200ms ease`
- Hover: `translateY(-4px)`

## Responsive Breakpoints

| Name | Min-width | Container | Columns |
|------|-----------|-----------|---------|
| Mobile | 0 | 100% - 40px | 1 |
| Tablet | 768px | 100% - 80px | 2 |
| Desktop | 1024px | 1200px | 3-4 |

## Animation Guidelines

- **Scroll reveal**: `opacity 0→1`, `translateY(24px→0)`, `600ms ease-out`, staggered 100ms per item
- **Hover transitions**: `200ms ease` for color, shadow, transform
- **Page load**: Navbar instant, hero fade-in `400ms`, below-fold on scroll
- **Respect**: `prefers-reduced-motion: reduce` — disable transforms, keep opacity fades
- **Performance**: Use `transform` and `opacity` only (GPU-composited). No `width`/`height` animations.

## Icon Usage

- **Library**: Lucide Icons (CDN: `unpkg.com/lucide`)
- **Service icons**: `calculator` (Finance), `scale` (Legal), `cpu` (Tech)
- **Size**: 24px inline, 40px feature cards, 48px hero features
- **Color**: `--gold` on dark bg, `--navy` on light bg
- **Stroke width**: 1.5px (default), 2px for emphasis

## Section Backgrounds (alternating)

1. Navbar — `--navy`
2. Hero — `--navy` (full-width)
3. Trust Bar — `--white`
4. Services — `--warm-gray`
5. Process — `--white`
6. Team — `--warm-gray`
7. Testimonials — `--navy`
8. Contact — `--white`
9. Footer — `--navy`

## Form Inputs

- Border: `1px solid --border`, radius `--radius-sm`
- Padding: `14px 16px`
- Focus: border `--gold`, `box-shadow: 0 0 0 3px rgba(212,175,55,0.15)`
- Error: border `--error`
- Font: Be Vietnam Pro 15px/400
