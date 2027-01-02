INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_ROOT', TRUE, 'Root', 'Root', '{"en-US":"Root"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_ADMINISTRATOR', TRUE, 'UserRoundStar', 'Administrator', '{"en-US":"Administrator"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS', TRUE, 'Settings', 'Settings', '{"en-US":"Settings"}'::jsonb, 99, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_MENU', TRUE, 'Menu', 'Menu', '{"en-US":"Menu"}'::jsonb, 2, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_DEVELOP', TRUE, 'Code', 'Develop', '{"en-US":"Develop"}'::jsonb, 3, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_groups (id, active, icon, name, name_lang, priority, persona)
VALUES ('ADMIN_SUPPORT', TRUE, 'Headset', 'Support', '{"en-US":"Support"}'::jsonb, 4, 'admin') ON CONFLICT (id) DO NOTHING;
