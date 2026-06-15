# Project Rules

<!-- HARNESS:BEGIN -->
## Harness

Claude Code loads this file into every session, but it does not auto-load
`AGENTS.md`. The bare `@` lines below import the always-required harness
context (the "Must in all lanes" set from `docs/CONTEXT_RULES.md`) at
context-load time. Never wrap them in backticks; that disables the import.

@AGENTS.md

@docs/FEATURE_INTAKE.md

Also run `scripts/bin/harness-cli query matrix` before starting work.

Lane-dependent context (`README.md`, `docs/HARNESS.md`, `docs/ARCHITECTURE.md`,
`docs/CONTEXT_RULES.md`, product docs, stories, decisions) is intentionally not
imported — read it per lane, as `docs/CONTEXT_RULES.md` prescribes.
<!-- HARNESS:END -->

<!-- HARNESS-CK:BEGIN -->
## Harness Durable Memory (project này có harness.db)

Sau khi LÀM xong (qua ck hay thủ công), GHI lại bằng `scripts/bin/harness-cli`:

- Sau khi chốt kế hoạch  → `harness-cli intake --type feature --summary "..." --lane normal`
  rồi `harness-cli story add --id <US> --title "..." --lane normal --verify "<lệnh test>"`
- Sau khi test PASS       → `harness-cli story verify <US>` (hoặc `harness-cli story update --id <US> --unit 1`)
- Cuối việc CÓ sửa code   → `harness-cli trace --summary "..." --outcome completed`
- Quyết định lớn (auth/data/API) → `harness-cli decision add --id <n> --title "..." --notes "why"`

Lane hợp lệ: `tiny | normal | high-risk`. Bỏ qua ghi nếu chỉ hỏi đáp / sửa typo (lane tiny).
harness là nguồn chính cho "why"; `/ck:journal` chỉ bổ sung, không ghi trùng.
<!-- HARNESS-CK:END -->
