CREATE TABLE IF NOT EXISTS profile_hashes (
  id VARCHAR(255) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  provider VARCHAR(255) NOT NULL DEFAULT 'password',
  hash_data VARCHAR(255),
  hash_salt VARCHAR(255),

  CONSTRAINT profile_hashes_pkey PRIMARY KEY (id),
  CONSTRAINT fk_profile_hashes_id_profiles_id
    FOREIGN KEY (id) REFERENCES profiles (id)
);

INSERT INTO profile_hashes (id, created_at, created_by, updated_at, updated_by, provider, hash_data, hash_salt)
VALUES (
  'SUPER_ADMIN',
  now(),
  'System',
  now(),
  'System',
  'password',
  'bb489d2cd0cbeb65d8b643408396a2ab',
  '52e4303a760eb30aa9a2a5feaad240e6'
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO profile_hashes (id, created_at, created_by, updated_at, updated_by, provider, hash_data, hash_salt)
VALUES (
  'ADMIN_ADMIN',
  now(),
  'System',
  now(),
  'System',
  'password',
  'bb489d2cd0cbeb65d8b643408396a2ab',
  '52e4303a760eb30aa9a2a5feaad240e6'
)
ON CONFLICT (id) DO NOTHING;
