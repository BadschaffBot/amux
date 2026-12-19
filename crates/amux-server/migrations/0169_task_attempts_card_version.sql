-- CW-2983c: record the card version an attempt ran against, so pickup
-- admission can count failures of the SAME version. NULL = legacy attempt.
CREATE TABLE IF NOT EXISTS task_attempts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    card TEXT NOT NULL,
    attempt INTEGER NOT NULL,
    worker TEXT NOT NULL,
    generation INTEGER NOT NULL,
    started_at INTEGER NOT NULL,
    ended_at INTEGER,
    outcome TEXT,
    to_status TEXT,
    ended_by TEXT,
    reason TEXT
);
ALTER TABLE task_attempts ADD COLUMN card_version TEXT;
