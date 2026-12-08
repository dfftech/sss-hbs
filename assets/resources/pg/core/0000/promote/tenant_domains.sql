CREATE TABLE IF NOT EXISTS tenant_domains (
  id VARCHAR(255) NOT NULL,
  tenant_id VARCHAR(255) NOT NULL,
  domain VARCHAR(255) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',

  CONSTRAINT tenant_domain_pkey PRIMARY KEY (id),
  CONSTRAINT tenant_domain_type_code_unique UNIQUE (tenant_id, domain),
  CONSTRAINT fk_tenant_id FOREIGN KEY (tenant_id) REFERENCES tenants (id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS tenant_domains_tenant_idx ON tenant_domains (tenant_id);
CREATE INDEX IF NOT EXISTS tenant_domains_domain_idx ON tenant_domains (domain);


INSERT INTO tenant_domains (
  id,
  tenant_id,
  domain,
  created_at,
  created_by,
  updated_at,
  updated_by
) VALUES (
  'local_localhost:4000',
  'local',
  'localhost:4000',
  now(),
  'System',
  now(),
  'System'
) ON CONFLICT (id) DO NOTHING;
