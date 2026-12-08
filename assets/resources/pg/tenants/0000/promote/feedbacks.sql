CREATE TABLE IF NOT EXISTS feedbacks (
  id VARCHAR(255) NOT NULL,
  title VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  screenshot JSONB,
  related_requests JSONB,
  submitted_at TIMESTAMPTZ NOT NULL,
  metadata JSONB,
  status VARCHAR(255) DEFAULT 'new',
  notes TEXT,
  type VARCHAR(255) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  CONSTRAINT feedbacks_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_feedbacks_type ON feedbacks (type);
CREATE INDEX IF NOT EXISTS idx_feedbacks_status ON feedbacks (status);
CREATE INDEX IF NOT EXISTS idx_feedbacks_type_status ON feedbacks (type, status);
