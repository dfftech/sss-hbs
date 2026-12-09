CREATE TABLE IF NOT EXISTS branches (
  id VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  legal_name VARCHAR(255) NOT NULL,
  country_code VARCHAR(255),
  contact_number VARCHAR(255),
  contact_email VARCHAR(255),
  contact_person VARCHAR(255),
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  status VARCHAR(255) NOT NULL DEFAULT 'pending',

  CONSTRAINT branches_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_branches_name ON branches (name);

INSERT INTO branches (
  id, name, legal_name, country_code, contact_number, contact_email, contact_person, active, created_at, updated_at, created_by, updated_by, status
) VALUES (
  'HEAD_OFFICE',
  'Dealer HQ',
  'Dealer HQ',
  'US',
  '1234567890',
  'dealer@admin.com',
  'Admin',
  TRUE,
  now(),
  now(),
  'System',
  'System',
  'verified'
)
ON CONFLICT (id) DO NOTHING;
