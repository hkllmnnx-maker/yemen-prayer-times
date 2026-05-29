/// Application-wide constant values for Yemen Prayer Times.
class AppConstants {
  AppConstants._();

  /// Display name of the application.
  static const String appName = 'Yemen Prayer Times';

  /// Default coordinates (Sana'a, Yemen) used when location is unavailable.
  static const double defaultLatitude = 15.3694;
  static const double defaultLongitude = 44.1910;

  /// Default IANA timezone for Yemen.
  static const String defaultTimezone = 'Asia/Aden';

  /// SharedPreferences storage keys.
  static const String prefKeyLatitude = 'pref_latitude';
  static const String prefKeyLongitude = 'pref_longitude';
  static const String prefKeyCalculationMethod = 'pref_calculation_method';
  static const String prefKeyNotificationsEnabled =
      'pref_notifications_enabled';
}
