CREATE TABLE IF NOT EXISTS enquiries (
  id          varchar(255) PRIMARY KEY,
  active      boolean      NOT NULL DEFAULT true,
  email       varchar(255) NOT NULL,
  name        varchar(255) NOT NULL,
  phone       varchar(50),
  summary     text,
  file_url    text,
  data        jsonb,
  type  varchar(255) NOT NULL DEFAULT 'contact-us',
  created_by  varchar(255) NOT NULL DEFAULT 'System',
  updated_by  varchar(255) NOT NULL DEFAULT 'System',
  created_at  timestamptz  NOT NULL DEFAULT now(),
  updated_at  timestamptz  NOT NULL DEFAULT now()
);
