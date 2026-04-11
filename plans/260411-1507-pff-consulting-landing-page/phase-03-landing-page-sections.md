# Phase 3: Landing Page Sections

## Context Links
- [Design Guidelines](../../docs/design-guidelines.md)
- [Wireframe](../../docs/wireframe/index.html)
- [Plan Overview](./plan.md)

## Overview
- **Priority**: P1
- **Status**: Complete
- **Effort**: 2h
- Build all landing page sections as Astro components. This is the bulk of visible content.

## Files to Create
- `src/components/hero-section.astro`
- `src/components/trust-bar-section.astro`
- `src/components/services-section.astro`
- `src/components/process-section.astro`
- `src/components/team-section.astro`
- `src/components/testimonials-section.astro`
- `src/pages/index.astro` — compose all sections

## Implementation Steps

### hero-section.astro
1. Navy bg, full-width
2. Asymmetric layout: text 55% left, visual 40% right
3. Gold badge: "Đối tác tin cậy từ 2014"
4. H1: "Giải Pháp Tư Vấn Toàn Diện Cho Doanh Nghiệp Việt Nam"
5. Subtitle paragraph
6. Dual CTAs: gold primary "Đặt Lịch Tư Vấn Miễn Phí" + outline secondary "Khám Phá Dịch Vụ"
7. Right side: 2x2 glassmorphic grid (Finance, Legal, Tech, Growth) — stronger opacity per approved wireframe
8. Radial gold accent glow behind grid
9. Responsive: stack vertically on mobile

### trust-bar-section.astro
1. White bg, border-bottom
2. 3-column grid with stats:
   - "500+" Doanh nghiệp
   - "10+" Năm kinh nghiệm
   - "98%" Khách hàng hài lòng
3. Gold accent on numbers
4. `.reveal` animation class

### services-section.astro
1. Warm-gray bg
2. Section header: tag "DỊCH VỤ" + H2 + subtitle
3. 3 cards in grid (1-col mobile, 3-col desktop):
   - **Tài Chính & Kế Toán**: calculator icon, description, "Tìm hiểu thêm" link
   - **Tư Vấn Pháp Lý**: scale icon, description, link
   - **Giải Pháp Công Nghệ**: cpu icon, description, link
4. Card hover: translateY(-4px) + shadow-lg
5. Lucide icons in navy-bg icon box
6. Staggered `.reveal` animations

### process-section.astro
1. White bg
2. Section header: "QUY TRÌNH" tag + H2
3. 3-step grid:
   - Step 1: "Tư Vấn" — initial consultation
   - Step 2: "Triển Khai" — implementation
   - Step 3: "Hỗ Trợ" — ongoing support
4. Numbered steps with connecting visual flow
5. Icons per step

### team-section.astro
1. Warm-gray bg
2. Section header: "ĐỘI NGŨ" tag + H2
3. 4 team member cards (1-col mobile, 2-col tablet, 4-col desktop):
   - Placeholder avatar (initials in circle)
   - Name, role, brief bio
4. Card style per design guidelines

### testimonials-section.astro
1. Navy bg
2. Section header with white text
3. 3 testimonial cards (1-col mobile, 3-col desktop):
   - Gold left-border quote
   - Client text (italic)
   - Author: avatar initials, name, company
   - Metric badge (e.g., "Giảm 40% chi phí")
4. Glassmorphic card style

### index.astro
1. Import BaseLayout
2. Compose sections in order: Hero → TrustBar → Services → Process → Team → Testimonials → (Contact from Phase 4)
3. Pass title/description to layout

## Lucide Icons (Important)
Wireframe uses runtime `data-lucide` attributes. In Astro, use build-time component imports from `@lucide/astro`:
```astro
---
import { Calculator, Scale, Cpu, TrendingUp, MapPin, Phone, Mail } from '@lucide/astro';
---
<Calculator class="w-7 h-7" />
```

## Vietnamese Content

All content in Vietnamese. Key text:
- Hero headline: "Giải Pháp Tư Vấn Toàn Diện Cho Doanh Nghiệp Việt Nam"
- Service descriptions: realistic consulting service descriptions
- Team: realistic Vietnamese names and roles
- Testimonials: realistic Vietnamese business testimonials with metrics

## Todo List
- [x] Create hero-section.astro
- [x] Create trust-bar-section.astro
- [x] Create services-section.astro
- [x] Create process-section.astro
- [x] Create team-section.astro
- [x] Create testimonials-section.astro
- [x] Create index.astro composing all sections
- [x] Verify all sections render per wireframe
- [x] Verify responsive layout on mobile/tablet/desktop

## Success Criteria
- All sections match wireframe design
- Responsive at 320px, 768px, 1024px+
- Scroll reveal animations trigger correctly
- Lucide icons render in all sections
- Vietnamese content displays correctly with diacritics
- No layout shifts or overflow issues
