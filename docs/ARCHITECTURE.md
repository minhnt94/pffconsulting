# Architecture

The application is the PFF Consulting marketing landing page: a static,
single-page site assembled from Astro components and served as prebuilt HTML/CSS.

## Technical Stack

| Layer | Choice | Notes |
| --- | --- | --- |
| Framework | Astro `^6.1.5` | Static site generator; default static output (no SSR adapter) |
| Styling | Tailwind CSS `^4.2.2` | Wired via `@tailwindcss/vite` plugin; base styles in `@layer base` |
| Icons | `@lucide/astro` `^1.8.0` | Astro-native Lucide icon components |
| SEO | `@astrojs/sitemap` `^3.7.2` | Sitemap generation; `site: https://pffconsulting.com` |
| Language | TypeScript | Extends `astro/tsconfigs/strict` |
| Module system | ESM | `"type": "module"`; npm + `package-lock.json` |
| Runtime (build) | Node.js | Astro CLI: `dev`, `build`, `preview` |
| Contact form | Formspree | `POST https://formspree.io/f/xbdpnoyj` via client `fetch` |
| Analytics | Google Analytics 4 | `gtag.js`, measurement ID `G-Q9ZMD7WHKZ` |

### Source Layout

```text
src/
  layouts/base-layout.astro     # shared <head>, GA script, page shell
  pages/index.astro             # single landing page, composes sections
  components/                    # navbar, hero, trust-bar, services,
                                 # process, team, testimonials,
                                 # contact, footer sections
  styles/global.css             # Tailwind entry + base layer
public/                          # favicon.svg, robots.txt
```

The layering, parse-first, and command/query sections below are generic thinking
templates retained from the harness baseline. They describe shape for a future
backend; they do not apply to the current static, no-backend landing page.

## Discovery Before Shape

Before proposing implementation shape, identify:

- Product surfaces: browser, mobile, desktop, CLI, API, worker, or service.
- Runtime stack: language, framework, database, queues, providers, and hosting.
- Core domains: the product concepts that deserve stable names and contracts.
- Boundary inputs: user input, API requests, webhooks, jobs, files, credentials,
  provider payloads, and environment configuration.
- Validation ladder: the smallest checks that can prove the selected stack.

Record stack choices in `docs/decisions/` when they meaningfully constrain
future work.

## Default Layering

```text
domain
  <- application
      <- infrastructure
          <- interface
              <- app surfaces
```

## Candidate Structure

```text
app/
  domain/
    entities/
    value-objects/
    repositories/
    services/

  application/
    commands/
    queries/
    handlers/

  infrastructure/
    database/
    logging/
    notifications/

  interface/
    controllers/
    dto/
    presenters/
    routes/
    middlewares/

surfaces/
  browser/
  mobile/
  desktop/
  cli/
```

This is a thinking template, not a scaffold. Create real folders only when a
story enters implementation and the selected stack needs them.

## Dependency Rule

Inner layers must not depend on outer layers.

| Layer | May depend on | Must not depend on |
| --- | --- | --- |
| domain | nothing project-external except tiny pure utilities | framework, database, UI, provider, process/env |
| application | domain | framework, UI, provider, database concrete clients |
| infrastructure | domain, application | interface controllers or UI |
| interface | all backend layers | UI state or platform shell assumptions |
| app surfaces | API contracts and app-facing clients | domain internals directly |

## Parse-First Boundary Rule

Unknown data must be parsed at boundaries before it enters inner code.

Boundaries include:

- HTTP request bodies, params, and query strings.
- Session payloads and identity claims.
- Environment variables.
- Database rows returned from external clients.
- Platform shell payloads.
- Deep links, tokens, and signed URLs.
- Provider webhooks, events, and async payloads.

Target flow:

```text
unknown input
  -> parser
  -> typed DTO or command
  -> application use case
  -> domain object/value object
```

Inner layers should work with meaningful product types such as `UserId`,
`AccountId`, `WorkspaceId`, `Role`, `DateRange`, or domain-specific IDs,
rather than repeatedly validating raw strings.

## Command/Query Boundary

If the product has both reads and writes, keep command/query separation clear at
the code level even when the storage layer is simple:

- Commands mutate state and own audit side effects.
- Queries read state and format for consumers.
- Shared domain rules live in domain/application, not controllers.

## Observability Contract

The future server should emit one canonical JSON log line per request with:

- timestamp
- level
- request_id
- user_id when known
- action
- duration_ms
- status_code
- message

Audit logs are product records. Application logs are operational records. Do not
use one as a substitute for the other.
