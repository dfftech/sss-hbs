INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_DASHBOARD', TRUE, '/dashboard', 'layout-dashboard', 'ADMIN_ROOT', 'Dashboard', '{"en-US":"Dashboard"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_ADMINISTRATOR_ORGS', TRUE, '/organizations', 'Building', 'ADMIN_ADMINISTRATOR', 'Organizations', '{"en-US":"Organizations"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_ADMINISTRATOR_PROFILES', TRUE, '/profiles', 'Users', 'ADMIN_ADMINISTRATOR', 'Profiles', '{"en-US":"Profiles"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_MENU_MANAGEMENT', TRUE, '/menu-management', 'Menu', 'ADMIN_MENU', 'Menu Management', '{"en-US":"Menu Management"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_MENU_ACCESS', TRUE, '/menu-access', 'User-Round-Key', 'ADMIN_MENU', 'Menu Access', '{"en-US":"Menu Access"}'::jsonb, 2, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_APP_SETTINGS', TRUE, '/app-settings', 'Settings', 'ADMIN_SETTINGS', 'App Settings', '{"en-US":"App Settings"}'::jsonb, 12, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_APP_CONSTANTS', TRUE, '/app-constants', 'SlidersVertical', 'ADMIN_SETTINGS', 'App Constants', '{"en-US":"App Constants"}'::jsonb, 12, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_TEMPLATES', TRUE, '/templates', 'Layout-Grid', 'ADMIN_SETTINGS', 'Templates', '{"en-US":"Templates"}'::jsonb, 12, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_SITE_CONTENT', TRUE, '/site-content', 'TextPen', 'ADMIN_SETTINGS', 'Site Content', '{"en-US":"Site Content"}'::jsonb, 12, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SETTINGS_DATABASE_MIGRATIONS', TRUE, '/database-migrations', 'Database', 'ADMIN_DEVELOP', 'Database Migrations', '{"en-US":"Database Migrations"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SUPPORT_FEEDBACKS', TRUE, '/feedbacks', 'MessageCircleExclamationPoint', 'ADMIN_SUPPORT', 'Feedbacks', '{"en-US":"Feedbacks"}'::jsonb, 1, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_SUPPORT_CONTACT_MESSAGES', TRUE, '/contact', 'MailExclamationPoint', 'ADMIN_SUPPORT', 'Contact Messages', '{"en-US":"Contact Messages"}'::jsonb, 2, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_ADMINISTRATOR_PROFILE_ACCESS', TRUE, '/role-assignor', 'UserRoundPen', 'ADMIN_ADMINISTRATOR', 'Profile Access', '{"en-US":"Profile Access"}'::jsonb, 2, 'admin') ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_links (id, active, href, icon, menu_group_id, name, name_lang, priority, persona)
VALUES ('ADMIN_DEVELOP_CACHE_RELOAD', TRUE, '/cache-reload', 'RefreshCw', 'ADMIN_DEVELOP', 'Cache Reload', '{"en-US":"Cache Reload"}'::jsonb, 2, 'admin') ON CONFLICT (id) DO NOTHING;
