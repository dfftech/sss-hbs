INSERT INTO menu_roles (id, name, name_lang, persona, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'ADMIN_ADMIN',
  'Admin',
  '{"en-US":"Admin"}'::jsonb,
  'admin',
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;
