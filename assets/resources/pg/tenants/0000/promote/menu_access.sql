CREATE TABLE IF NOT EXISTS menu_access (
  id VARCHAR(255) NOT NULL,
  menu_role_id VARCHAR(255) NOT NULL,
  menu_link_id VARCHAR(255) NOT NULL,
  "read" BOOLEAN NOT NULL,
  "create" BOOLEAN NOT NULL,
  "update" BOOLEAN NOT NULL,
  "delete" BOOLEAN NOT NULL,
  persona VARCHAR(255) NOT NULL,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT menu_access_pkey PRIMARY KEY (id),
  CONSTRAINT fk_menu_access_role_id_menu_roles
    FOREIGN KEY (menu_role_id) REFERENCES menu_roles (id) ON DELETE CASCADE,
  CONSTRAINT fk_menu_access_menu_link_id_menu_links
    FOREIGN KEY (menu_link_id) REFERENCES menu_links (id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_menu_access_menu_role_id ON menu_access (menu_role_id);
CREATE INDEX IF NOT EXISTS idx_menu_access_menu_link_id ON menu_access (menu_link_id);
CREATE INDEX IF NOT EXISTS menu_access_persona_idx ON menu_access (persona);
