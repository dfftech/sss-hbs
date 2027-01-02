INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_DASHBOARD', 'admin', 'ADMIN_ADMIN', 'ADMIN_DASHBOARD', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_ADMINISTRATOR_ORGS', 'admin', 'ADMIN_ADMIN', 'ADMIN_ADMINISTRATOR_ORGS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_ADMINISTRATOR_PROFILES', 'admin', 'ADMIN_ADMIN', 'ADMIN_ADMINISTRATOR_PROFILES', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_MENU_MANAGEMENT', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_MENU_MANAGEMENT', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_MENU_ACCESS', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_MENU_ACCESS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_APP_SETTINGS', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_APP_SETTINGS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_APP_CONSTANTS', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_APP_CONSTANTS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_TEMPLATES', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_TEMPLATES', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_SITE_CONTENT', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_SITE_CONTENT', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SETTINGS_DATABASE_MIGRATIONS', 'admin', 'ADMIN_ADMIN', 'ADMIN_SETTINGS_DATABASE_MIGRATIONS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SUPPORT_FEEDBACKS', 'admin', 'ADMIN_ADMIN', 'ADMIN_SUPPORT_FEEDBACKS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_SUPPORT_CONTACT_MESSAGES', 'admin', 'ADMIN_ADMIN', 'ADMIN_SUPPORT_CONTACT_MESSAGES', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_ADMINISTRATOR_PROFILE_ACCESS', 'admin', 'ADMIN_ADMIN', 'ADMIN_ADMINISTRATOR_PROFILE_ACCESS', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;

INSERT INTO menu_access (id, persona, menu_role_id, menu_link_id, "read", "create", "update", "delete")
VALUES ('ADMIN_ADMIN_ADMIN_DEVELOP_CACHE_RELOAD', 'admin', 'ADMIN_ADMIN', 'ADMIN_DEVELOP_CACHE_RELOAD', TRUE, TRUE, TRUE, TRUE) ON CONFLICT (id) DO NOTHING;
