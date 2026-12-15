CREATE TABLE IF NOT EXISTS enquiries (
  id VARCHAR(255) NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  email VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  phone VARCHAR(50),
  summary TEXT,
  type TEXT DEFAULT 'contact_us',
  file_url TEXT,
  data JSONB,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT enquiries_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS enquiries_type_active_idx ON enquiries (type, active);
