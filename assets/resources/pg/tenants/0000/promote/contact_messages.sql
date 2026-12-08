-- What the message is about (free text, e.g. the topic chosen on the contact form).
ALTER TABLE contact_messages ADD COLUMN IF NOT EXISTS topic VARCHAR(255);
ALTER TABLE contact_messages ADD COLUMN IF NOT EXISTS branch_id VARCHAR(255);
ALTER TABLE contact_messages ADD COLUMN IF NOT EXISTS note TEXT;

CREATE INDEX IF NOT EXISTS contact_messages_branch_id_idx ON contact_messages (branch_id);
