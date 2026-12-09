CREATE TABLE IF NOT EXISTS site_contents (
  id VARCHAR(255) NOT NULL,
  type VARCHAR(64) NOT NULL,
  version VARCHAR(64) NOT NULL,
  lang VARCHAR(255) NOT NULL DEFAULT 'en-US',
  content TEXT NOT NULL,
  priority INTEGER NOT NULL DEFAULT 0,
  active BOOLEAN NOT NULL DEFAULT false,
  created_by VARCHAR(255) NOT NULL DEFAULT 'System',
  updated_by VARCHAR(255) NOT NULL DEFAULT 'System',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT site_contents_pkey PRIMARY KEY (id),
  CONSTRAINT site_contents_type_version_lang_unique UNIQUE (type, version, lang)
);

CREATE INDEX IF NOT EXISTS site_contents_type_idx ON site_contents (type);
CREATE INDEX IF NOT EXISTS site_contents_lang_idx ON site_contents (lang);
CREATE INDEX IF NOT EXISTS site_contents_active_idx ON site_contents (active);
CREATE INDEX IF NOT EXISTS site_contents_priority_idx ON site_contents (priority DESC);

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'PRIVACY_POLICIES_1_0_EN_US',
  'PRIVACY_POLICIES',
  '1.0',
  'en-US',
  $md$# Privacy Policy

Your privacy matters to us. This policy explains what information YourAppName collects, how it is used, and the choices you have.

## Information we collect

Account details you provide (name, email, mobile) and basic usage data needed to run the service.

## How we use it

To provide and improve the service, secure your account, and send service messages.

## Your choices

You can request access, correction or deletion of your data by contacting us.$md$,
  6,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'TERMS_CONDITIONS_1_0_EN_US',
  'TERMS_CONDITIONS',
  '1.0',
  'en-US',
  $md$# Terms and Conditions

By using YourAppName you agree to these terms.

## Use of service

You agree to use the service lawfully and keep your account credentials secure.

## Changes

We may update these terms from time to time. Continued use means you accept the updated terms.$md$,
  5,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'ABOUT_US_1_0_EN_US',
  'ABOUT_US',
  '1.0',
  'en-US',
  $md$# About Us

YourAppName is built to make things simple for our customers. Our team is committed to quality, transparency and reliable service.$md$,
  4,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'DISCLAIMERS_1_0_EN_US',
  'DISCLAIMERS',
  '1.0',
  'en-US',
  $md$# Disclaimer

The information on YourAppName is provided for general purposes only and is offered *as is*, without warranties of any kind. We are not liable for any loss arising from its use.$md$,
  3,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'RETURNS_REFUNDS_POLICY_1_0_EN_US',
  'RETURNS_REFUNDS_POLICY',
  '1.0',
  'en-US',
  $md$# Returns and Refunds Policy

If you are not satisfied with a purchase, contact us within 7 days of delivery to request a return or refund.

## Eligibility

Items must be unused and in original condition.

## Refunds

Approved refunds are issued to the original payment method within 5 to 7 business days.$md$,
  2,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO site_contents (id, type, version, lang, content, priority, active, created_by, updated_by, created_at, updated_at)
VALUES (
  'CONTACT_US_1_0_EN_US',
  'CONTACT_US',
  '1.0',
  'en-US',
  $md$# Contact Us

Questions or feedback? Reach us at support@yourapp.com or call +00 0000 000000.

We usually reply within one business day.$md$,
  1,
  TRUE,
  'System',
  'System',
  now(),
  now()
)
ON CONFLICT (id) DO NOTHING;
