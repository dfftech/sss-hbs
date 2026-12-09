-- OTP email (en-US): message above, OTP centered, message below
INSERT INTO templates (id, name, lang, channel, subject, content, active, created_by, created_at, updated_by, updated_at)
VALUES (
  'otp-email_en-US',
  'otp-email',
  'en-US',
  'email',
  'Your one-time password',
  $otp_email_en$
  ![Logo]({{#if data.logoUrl}}{{data.logoUrl}}{{else}}https://www.w3.org/Icons/w3c_home.png{{/if}})

  {{#if data.smsStartMessage}}{{data.smsStartMessage}}{{else}}Your one-time password is:{{/if}}

  # {{data.otp}}

  {{#if data.smsEndMessage}}{{data.smsEndMessage}}{{else}}Do not share this code with anyone. It expires soon.{{/if}}
  $otp_email_en$,
  TRUE,
  'System',
  now(),
  'System',
  now()
)
ON CONFLICT (id) DO NOTHING;

-- OTP SMS / plain text (en-US): above + OTP + below
INSERT INTO templates (id, name, lang, channel, subject, content, active, created_by, created_at, updated_by, updated_at)
VALUES (
  'otp-sms_en-US',
  'otp-sms',
  'en-US',
  'sms',
  NULL,
  '{{#if data.messageAbove}}{{data.messageAbove}}{{else}}{{#if data.smsStartMessage}}{{data.smsStartMessage}}{{else}}Your OTP is{{/if}}{{/if}} {{data.otp}} {{#if data.messageBelow}}{{data.messageBelow}}{{else}}{{#if data.smsEndMessage}}{{data.smsEndMessage}}{{else}}Do not share this code.{{/if}}{{/if}}',
  TRUE,
  'System',
  now(),
  'System',
  now()
)
ON CONFLICT (id) DO NOTHING;

INSERT INTO templates (id, name, lang, channel, subject, content, active, created_by, created_at, updated_by, updated_at)
VALUES (
  'reset-password-success_en-US',
  'reset-password-success',
  'en-US',
  'email',
  'Your password was reset',
  $reset_password_success_en$
  ![Logo]({{#if data.logoUrl}}{{data.logoUrl}}{{else}}https://www.w3.org/Icons/w3c_home.png{{/if}})

  Your password was reset successfully.

  ## Password updated

  If you did not change your password, contact support immediately.
  $reset_password_success_en$,
  TRUE,
  'System',
  now(),
  'System',
  now()
)
ON CONFLICT (id) DO NOTHING;

-- Store verification (en-US): store details + login credentials + verify action
INSERT INTO templates (id, name, lang, channel, subject, content, active, created_by, created_at, updated_by, updated_at)
VALUES (
  'store-verification_en-US',
  'store-verification',
  'en-US',
  'email',
  'Verify Your Store Details',
  $store_verification_en$
  # Verify Your Store Details

  Your store has been created and is currently in In-Progress status. Please verify your store details and fill in the store address.

  ---

  ### 🏪 Store Information

  | Field | Details |
  | :--- | :--- |
  | **Store ID** | `{{#if data.storeId}}{{data.storeId}}{{else}}{{data.id}}{{/if}}` |
  | **Store Name** | {{#if data.storeName}}{{data.storeName}}{{else}}{{data.name}}{{/if}} |
  | **Legal Name** | {{data.legalName}} |
  | **Country Code** | {{data.countryCode}} |
  | **Contact Person** | {{data.contactPerson}} |
  | **Contact Number** | {{data.contactNumber}} |
  | **Contact Email** | {{data.contactEmail}} |

  ---

  ### 🔐 Login Credentials

  Use the following credentials to access your store portal:

  - **Login Email:** `{{data.loginEmail}}`
  - **Password:** `{{data.password}}`

  > **Security Notice:** Do not share these credentials with anyone.

  ---

  Completing the store address will finish the store setup.

  {{#if data.actionUrl}}
  [Verify & Complete Store Address]({{data.actionUrl}})
  {{/if}}

  ---

  *If you did not register this store or have questions, please contact our support team.*
  $store_verification_en$,
  TRUE,
  'System',
  now(),
  'System',
  now()
)
ON CONFLICT (id) DO NOTHING;

-- Organization Creation Notification (en-US): organization details + login credentials + verify action
INSERT INTO templates (id, name, lang, channel, subject, content, active, created_by, created_at, updated_by, updated_at)
VALUES (
  'org-creation-notification_en-US',
  'org-creation-notification',
  'en-US',
  'email',
  'Organization Created Successfully - Login Credentials',
  $org_creation_notification_en$
  # Organization Created Successfully

  Your organization has been successfully created. Below are the organization details and your administrator login credentials.

  ---

  ### 🏢 Organization Details

  | Field | Details |
  | :--- | :--- |
  | **Organization ID** | `{{#if data.orgId}}{{data.orgId}}{{else}}{{data.id}}{{/if}}` |
  | **Organization Name** | {{#if data.orgName}}{{data.orgName}}{{else}}{{data.name}}{{/if}} |

  ---

  ### 🏛️ Head Office Details

  | Field | Details |
  | :--- | :--- |
  | **Head Office Name** | {{data.headOfficeName}} |
  | **Head Office Email** | {{data.headOfficeEmail}} |

  ---

  ### 👤 Contact Person Details

  | Field | Details |
  | :--- | :--- |
  | **Contact Person Name** | {{#if data.contactPersonName}}{{data.contactPersonName}}{{else}}{{data.contactPerson}}{{/if}} |
  | **Contact Person Email** | {{#if data.contactPersonEmail}}{{data.contactPersonEmail}}{{else}}{{data.loginEmail}}{{/if}} |

  ---

  ### 🔐 Login Credentials

  Use the following credentials to access your organization portal:

  - **Login Email:** `{{#if data.loginEmail}}{{data.loginEmail}}{{else}}{{data.contactPersonEmail}}{{/if}}`
  - **Password:** `{{data.password}}`

  > **Security Notice:** Do not share these credentials with anyone. Please change your password upon initial login.

  ---

  Please log in to your organization portal and change your password.

  {{#if data.actionUrl}}
  [Access Organization Portal]({{data.actionUrl}})
  {{/if}}

  ---
  *If you did not request this organization or have questions, please contact our support team.*
  $org_creation_notification_en$,
  TRUE,
  'System',
  now(),
  'System',
  now()
)
ON CONFLICT (id) DO NOTHING;
