CREATE TABLE IF NOT EXISTS upload_files (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  url TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'not_started',
  type TEXT NOT NULL,
  provider TEXT NOT NULL,
  summary TEXT DEFAULT NULL,
  error_summary TEXT DEFAULT NULL,
  active BOOLEAN DEFAULT TRUE,
  created_by TEXT DEFAULT 'System',
  updated_by TEXT DEFAULT 'System',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_upload_files_provider
  ON upload_files (provider);

CREATE INDEX IF NOT EXISTS idx_upload_files_type
  ON upload_files (type);
