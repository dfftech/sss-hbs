DELETE FROM templates
WHERE id IN (
  'otp-email_en-US',
  'otp-sms_en-US',
  'reset-password-success_en-US',
  'store-verification_en-US',
  'org-creation-notification_en-US'
);
