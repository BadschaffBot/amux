-- CW-2983c: stable admission identity across progress appends.
-- content_hash is the hash of the card after a progress note; spec_version is
-- the version the worker was originally admitted against.
CREATE TABLE admission_card_versions (
    card TEXT PRIMARY KEY,
    content_hash TEXT NOT NULL,
    spec_version TEXT NOT NULL
);
