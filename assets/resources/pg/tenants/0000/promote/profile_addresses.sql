CREATE TABLE IF NOT EXISTS profile_addresses (
  id VARCHAR(255) NOT NULL,
  profile_id VARCHAR(255) NOT NULL,
  address_id VARCHAR(255) NOT NULL,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT profile_addresses_pkey PRIMARY KEY (id),
  CONSTRAINT profile_addresses_profile_id_fkey
    FOREIGN KEY (profile_id) REFERENCES profiles (id),
  CONSTRAINT profile_addresses_address_id_fkey
    FOREIGN KEY (address_id) REFERENCES addresses (id)
);

CREATE INDEX IF NOT EXISTS profile_addresses_profile_id_idx ON profile_addresses (profile_id);
CREATE INDEX IF NOT EXISTS profile_addresses_address_id_idx ON profile_addresses (address_id);

INSERT INTO profile_addresses (
  id, profile_id, address_id
) VALUES (
  'BRANCH_ADMIN_ADDRESS_ID',
  'BRANCH_ADMIN',
  'ADMIN_ADDRESS_ID'
)
ON CONFLICT (id) DO NOTHING;