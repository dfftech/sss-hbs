
INSERT INTO app_settings (id, type, code, name, is_public, data)
VALUES ('integration_smtp', 'integration', 'smtp', 'SMTP Settings', false,
'{"service": "smtp"}'::jsonb)
ON CONFLICT (id) DO UPDATE SET
  type = EXCLUDED.type,
  code = EXCLUDED.code,
  name = EXCLUDED.name,
  is_public = EXCLUDED.is_public,
  data = EXCLUDED.data,
  updated_by = 'System',
  updated_at = now();
