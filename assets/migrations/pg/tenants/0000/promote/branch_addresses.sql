CREATE TABLE IF NOT EXISTS branch_addresses (
  id VARCHAR(255) NOT NULL,
  branch_id VARCHAR(255) NOT NULL,
  address_id VARCHAR(255) NOT NULL,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT branch_addresses_pkey PRIMARY KEY (id),
  CONSTRAINT branch_addresses_branch_id_fkey
    FOREIGN KEY (branch_id) REFERENCES branches (id),
  CONSTRAINT branch_addresses_address_id_fkey
    FOREIGN KEY (address_id) REFERENCES addresses (id)
);

CREATE INDEX IF NOT EXISTS branch_addresses_branch_id_idx ON branch_addresses (branch_id);
CREATE INDEX IF NOT EXISTS branch_addresses_address_id_idx ON branch_addresses (address_id);

INSERT INTO branch_addresses (
  id, branch_id, address_id
) VALUES (
  'HEAD_OFFICE_ADDRESS_ID',
  'HEAD_OFFICE',
  'BRANCH_ADDRESS_ID'
)
ON CONFLICT (id) DO NOTHING;
