INSERT INTO menu_roles (id, name, name_lang, persona, active, created_by, updated_by, created_at, updated_at)
VALUES
(
  'ORG_ADMIN',
  'Organization Admin',
  '{"en-US":"Organization Admin"}'::jsonb,
  'admin',
  TRUE,
  'System',
  'System',
  now(),
  now()
),
(
  'ORG_STAFF',
  'Organization Staff',
  '{"en-US":"Organization Staff"}'::jsonb,
  'admin',
  TRUE,
  'System',
  'System',
  now(),
  now()
),
(
  'ORG_BRANCH_ADMIN',
  'Store Admin',
  '{"en-US":"Store Admin"}'::jsonb,
  'admin',
  TRUE,
  'System',
  'System',
  now(),
  now()
),
(
  'ORG_BRANCH_STAFF',
  'Store Staff',
  '{"en-US":"Store Staff"}'::jsonb,
  'admin',
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;
