CREATE TABLE IF NOT EXISTS addresses (
  id VARCHAR(255) NOT NULL,
  address TEXT NOT NULL,
  area VARCHAR(255),
  city VARCHAR(255),
  state VARCHAR(255),
  country VARCHAR(255),
  zipcode VARCHAR(32),
  type VARCHAR(100) NOT NULL,
  lat DOUBLE PRECISION,
  lng DOUBLE PRECISION,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT addresses_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS addresses_type_idx ON addresses (type);
CREATE INDEX IF NOT EXISTS addresses_city_idx ON addresses (city);
CREATE INDEX IF NOT EXISTS addresses_zipcode_idx ON addresses (zipcode);

INSERT INTO addresses (
  id, address, area, city, state, country, zipcode, type, lat, lng, created_by, updated_by, created_at, updated_at
) VALUES (
  'BRANCH_ADDRESS_ID',
  '123 Main St',
  'Main St',
  'City',
  'State',
  'Country',
  '12345',
  'branch',
  123.456,
  789.012,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;


INSERT INTO addresses (
  id, address, area, city, state, country, zipcode, type, lat, lng, created_by, updated_by, created_at, updated_at
) VALUES (
  'ADMIN_ADDRESS_ID',
  '123 Main St',
  'Main St',
  'City',
  'State',
  'Country',
  '12345',
  'profile',
  123.456,
  789.012,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

