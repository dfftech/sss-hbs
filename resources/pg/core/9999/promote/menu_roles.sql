INSERT INTO menu_roles (id, name, name_lang, persona, active)
VALUES ('ADMIN_ADMIN', 'Admin', '{"en-US":"Admin"}'::jsonb, 'admin', TRUE) ON CONFLICT (id) DO NOTHING;
