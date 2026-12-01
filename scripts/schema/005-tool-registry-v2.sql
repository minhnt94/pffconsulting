-- Harness v0 schema - migration 005
-- Align the tool registry with the capability-based model the CLI binary
-- expects (kind, capability, scan_target, status, checked_at). The original
-- 003 tool table predates that model; these columns are additive so existing
-- columns and any registered rows are preserved.

ALTER TABLE tool ADD COLUMN kind        TEXT NOT NULL DEFAULT 'cli';
ALTER TABLE tool ADD COLUMN capability  TEXT;
ALTER TABLE tool ADD COLUMN scan_target TEXT;
ALTER TABLE tool ADD COLUMN status      TEXT NOT NULL DEFAULT 'unknown';
ALTER TABLE tool ADD COLUMN checked_at  TEXT;

INSERT INTO schema_version (version) VALUES (5);
