DROP TABLE IF EXISTS products;

CREATE TABLE IF NOT EXISTS products (
  id VARCHAR(255) PRIMARY KEY,
  item_number VARCHAR(255),
  name_lang JSONB NOT NULL DEFAULT '{}'::jsonb,
  description_lang JSONB NOT NULL DEFAULT '{}'::jsonb,
  summary_lang JSONB NOT NULL DEFAULT '{}'::jsonb,
  image_url TEXT,
  purchase_link TEXT,
  category_code TEXT,
  category_name TEXT,
  type VARCHAR(255),
  branch_id VARCHAR(255) NOT NULL REFERENCES branches (id) ON UPDATE CASCADE ON DELETE CASCADE,
  variant JSONB NOT NULL DEFAULT '{}'::jsonb,
  active BOOLEAN DEFAULT TRUE,
  created_by VARCHAR(255) DEFAULT 'System',
  updated_by VARCHAR(255) DEFAULT 'System',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_products_item_number
  ON products (item_number);

CREATE INDEX IF NOT EXISTS idx_products_category_code
  ON products (category_code);

CREATE INDEX IF NOT EXISTS idx_products_branch_id
  ON products (branch_id);
