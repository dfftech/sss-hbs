CREATE TABLE IF NOT EXISTS locales (
  id VARCHAR(255) NOT NULL,
  lang VARCHAR(255) NOT NULL,
  country VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  dir VARCHAR(10) NOT NULL,
  locale VARCHAR(255) NOT NULL,
  active BOOLEAN NOT NULL,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT locales_pkey PRIMARY KEY (id),
  CONSTRAINT locales_dir_check CHECK (dir IN ('ltr', 'rtl'))
);

CREATE INDEX IF NOT EXISTS locales_active_idx ON locales (active);
CREATE INDEX IF NOT EXISTS locales_locale_idx ON locales (locale);

INSERT INTO locales (id, lang, country, name, dir, locale, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'en-US',
  'en',
  'US',
  'English',
  'ltr',
  'English',
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO locales (id, lang, country, name, dir, locale, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'ar-SA',
  'ar',
  'SA',
  'العربية',
  'rtl',
  'العربية',
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;
