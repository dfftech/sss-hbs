CREATE TABLE IF NOT EXISTS branch_profiles (
  id VARCHAR(255) NOT NULL,
  branch_id VARCHAR(255) NOT NULL,
  profile_id VARCHAR(255) NOT NULL,
  is_default BOOLEAN NOT NULL DEFAULT false,
  active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',

  CONSTRAINT branch_profiles_pkey PRIMARY KEY (id),
  CONSTRAINT fk_branch_profiles_branch_id_branches
    FOREIGN KEY (branch_id) REFERENCES branches (id) ON DELETE CASCADE,
  CONSTRAINT fk_branch_profiles_profile_id_profiles
    FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE,
  CONSTRAINT uq_branch_profiles_branch_profile UNIQUE (branch_id, profile_id)
);

CREATE INDEX IF NOT EXISTS idx_branch_profiles_branch_id ON branch_profiles (branch_id);
CREATE INDEX IF NOT EXISTS idx_branch_profiles_profile_id ON branch_profiles (profile_id);
CREATE UNIQUE INDEX IF NOT EXISTS uq_branch_profiles_profile_default
  ON branch_profiles (profile_id)
  WHERE is_default = true;

INSERT INTO branch_profiles (
  id, branch_id, profile_id, is_default, active, created_at, updated_at, created_by, updated_by
) VALUES (
  'HEAD_OFFICE_ADMIN_PROFILE',
  'HEAD_OFFICE',
  'BRANCH_ADMIN',
  TRUE,
  TRUE,
  now(),
  now(),
  'System',
  'System'
)
ON CONFLICT (id) DO NOTHING;
