CREATE TABLE IF NOT EXISTS tenants (
  id VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  db TEXT NOT NULL,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',

  CONSTRAINT tenants_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS tenants_active_idx ON tenants (active);

INSERT INTO tenants (
  id,
  name,
  db,
  active,
  created_at,
  created_by,
  updated_at,
  updated_by
) VALUES (
  'local',
  'Local Organization',
  'postgres://postgres:postgres@localhost:5432/organization',
  TRUE,
  now(),
  'System',
  now(),
  'System'
)
ON CONFLICT (id) DO NOTHING;
