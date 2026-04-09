class AppConstants {
  AppConstants._();

  static const String appName = 'مساعدي اليوم';
  static const String appNameEn = 'Helper Today';

  // Default currency
  static const String defaultCurrency = 'SAR';

  // Budget thresholds
  static const double budgetCautionThreshold = 0.6;
  static const double budgetDangerThreshold = 0.8;

  // SMS auto-link confidence threshold
  static const double smsLinkConfidenceThreshold = 0.75;

  // SMS amount match tolerance (±)
  static const double smsAmountTolerance = 0.01;

  // Overdue notification advance days
  static const int overdueNotificationDays = 2;

  // Invoice number format
  static const String invoicePrefix = 'INV';

  // Assets paths
  static const String assetsImages = 'assets/images/';

  // Shared preferences keys
  static const String prefOnboardingComplete = 'onboarding_complete';
  static const String prefThemeMode = 'theme_mode';
  static const String prefLocale = 'locale';
  static const String prefSmsAutoRead = 'sms_auto_read';
  static const String prefActivePlanId = 'active_plan_id';
}
