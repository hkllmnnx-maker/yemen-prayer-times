/// Application-wide constant values for Yemen Prayer Times.
class AppConstants {
  AppConstants._();

  /// Display name of the application.
  static const String appName = 'Yemen Prayer Times';
  static const String appNameAr = 'مواقيت الصلاة - اليمن';

  /// Default coordinates (Sana'a, Yemen) used when location is unavailable.
  static const double defaultLatitude = 15.3694;
  static const double defaultLongitude = 44.1910;
  static const String defaultCityName = 'صنعاء';

  /// Default IANA timezone for Yemen.
  static const String defaultTimezone = 'Asia/Aden';

  /// SharedPreferences storage keys.
  static const String prefKeyLatitude = 'pref_latitude';
  static const String prefKeyLongitude = 'pref_longitude';
  static const String prefKeyCityName = 'pref_city_name';
  static const String prefKeyCalculationMethod = 'pref_calculation_method';
  static const String prefKeyMadhab = 'pref_madhab';
  static const String prefKeyNotificationsEnabled =
      'pref_notifications_enabled';
  static const String prefKeyThemeMode = 'pref_theme_mode';
  static const String prefKeyUseDeviceLocation = 'pref_use_device_location';

  /// Notification channel configuration.
  static const String notificationChannelId = 'prayer_times_channel';
  static const String notificationChannelName = 'Prayer Times';
  static const String notificationChannelDesc =
      'Notifications for the five daily prayer times';
}

/// A predefined Yemeni city with its coordinates.
class YemenCity {
  const YemenCity({
    required this.nameAr,
    required this.nameEn,
    required this.latitude,
    required this.longitude,
  });

  final String nameAr;
  final String nameEn;
  final double latitude;
  final double longitude;
}

/// Predefined list of major Yemeni cities.
class YemenCities {
  YemenCities._();

  static const List<YemenCity> all = [
    YemenCity(nameAr: 'صنعاء', nameEn: "Sana'a", latitude: 15.3694, longitude: 44.1910),
    YemenCity(nameAr: 'عدن', nameEn: 'Aden', latitude: 12.7855, longitude: 45.0187),
    YemenCity(nameAr: 'تعز', nameEn: 'Taiz', latitude: 13.5789, longitude: 44.0178),
    YemenCity(nameAr: 'الحديدة', nameEn: 'Al Hudaydah', latitude: 14.7978, longitude: 42.9545),
    YemenCity(nameAr: 'إب', nameEn: 'Ibb', latitude: 13.9667, longitude: 44.1833),
    YemenCity(nameAr: 'ذمار', nameEn: 'Dhamar', latitude: 14.5429, longitude: 44.4053),
    YemenCity(nameAr: 'المكلا', nameEn: 'Al Mukalla', latitude: 14.5425, longitude: 49.1242),
    YemenCity(nameAr: 'سيئون', nameEn: 'Seiyun', latitude: 15.9426, longitude: 48.7884),
    YemenCity(nameAr: 'صعدة', nameEn: 'Saada', latitude: 16.9402, longitude: 43.7637),
    YemenCity(nameAr: 'حجة', nameEn: 'Hajjah', latitude: 15.6943, longitude: 43.6050),
    YemenCity(nameAr: 'مأرب', nameEn: 'Marib', latitude: 15.4204, longitude: 45.3258),
    YemenCity(nameAr: 'عمران', nameEn: 'Amran', latitude: 15.6594, longitude: 43.9439),
    YemenCity(nameAr: 'البيضاء', nameEn: 'Al Bayda', latitude: 13.9892, longitude: 45.5740),
    YemenCity(nameAr: 'زبيد', nameEn: 'Zabid', latitude: 14.1956, longitude: 43.3152),
    YemenCity(nameAr: 'الغيضة', nameEn: 'Al Ghaydah', latitude: 16.2079, longitude: 52.1751),
  ];
}
