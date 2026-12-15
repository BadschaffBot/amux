-- CW-2983c: record the card version an attempt ran against, so pickup
-- admission can count failures of the SAME version. NULL = legacy attempt.
ALTER TABLE task_attempts ADD COLUMN card_version TEXT;
