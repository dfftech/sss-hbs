CREATE TABLE IF NOT EXISTS templates (
  id VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  lang VARCHAR(255) NOT NULL DEFAULT 'en-US',
  channel VARCHAR(32) NOT NULL DEFAULT 'email',
  subject VARCHAR(255) NULL,
  content TEXT NOT NULL,
  active BOOLEAN NOT NULL DEFAULT true,
  created_by VARCHAR(127) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_by VARCHAR(127) NOT NULL DEFAULT 'System',
  updated_at TIMESTAMPTZ NULL DEFAULT now(),

  CONSTRAINT templates_pkey PRIMARY KEY (id),
  CONSTRAINT templates_uq_name_lang UNIQUE (name, lang)
);

CREATE INDEX IF NOT EXISTS templates_lang_idx ON templates (lang);
CREATE INDEX IF NOT EXISTS templates_channel_idx ON templates (channel);
CREATE INDEX IF NOT EXISTS templates_active_idx ON templates (active);
