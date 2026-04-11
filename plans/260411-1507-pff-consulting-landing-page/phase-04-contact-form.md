# Phase 4: Contact Form & Formspree

## Context Links
- [Design Guidelines](../../docs/design-guidelines.md)
- [Wireframe](../../docs/wireframe/index.html)
- [Plan Overview](./plan.md)

## Overview
- **Priority**: P1
- **Status**: Complete
- **Effort**: 0.5h
- Build contact section with working form via Formspree.

## Files to Create
- `src/components/contact-section.astro`

## Files to Modify
- `src/pages/index.astro` — add ContactSection before Footer

## Implementation Steps

### contact-section.astro
1. White bg, split layout (info left + form right on desktop)
2. **Left side** — contact info:
   - H2: "Liên Hệ Với Chúng Tôi"
   - Address, phone, email with Lucide icons (map-pin, phone, mail)
   - Business hours
3. **Right side** — Formspree form:
   - `<form action="https://formspree.io/f/{FORM_ID}" method="POST">`
   - Fields: Họ và tên (text), Email (email), Tin nhắn (textarea)
   - Submit button: gold primary "Gửi Tin Nhắn"
   - Form row: name + email side-by-side on desktop
4. Input styling per design guidelines:
   - Border `--border`, radius `--radius-sm`
   - Focus: gold border + gold glow shadow
5. **Spam protection**: add Formspree `_gotcha` honeypot field (hidden input, bots fill it, humans don't)
   ```html
   <input type="text" name="_gotcha" style="display:none" tabindex="-1" autocomplete="off">
   ```
6. Client-side validation: required fields, email format
7. **Form submission UX**: use JS `fetch()` to submit, show inline success/error message instead of redirecting to Formspree's thank-you page
   - On success: show "Cảm ơn! Chúng tôi sẽ liên hệ sớm nhất." message
   - On error: show "Có lỗi xảy ra. Vui lòng thử lại." message
   - Add `_subject` hidden field for email subject line
8. Add `.reveal` animation

### Formspree Setup
- User needs to create free Formspree account at formspree.io
- Create new form, get form ID
- Replace `{FORM_ID}` placeholder in contact-section.astro
- Free tier: 50 submissions/month

## Todo List
- [x] Create contact-section.astro with split layout
- [x] Add form with Formspree action URL placeholder
- [x] Style inputs per design guidelines
- [x] Add to index.astro
- [x] Verify form layout on mobile/desktop

## Success Criteria
- Form renders with correct styling
- Split layout: info left, form right (desktop), stacked (mobile)
- Input focus states show gold border
- Form submits to Formspree (once user adds form ID)
- Required field validation works
