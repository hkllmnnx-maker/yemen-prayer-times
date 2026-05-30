import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Supported Asr calculation schools.
enum AsrMadhab { shafi, hanafi }

extension AsrMadhabInfo on AsrMadhab {
  String get nameAr => this == AsrMadhab.shafi ? 'الشافعي' : 'الحنفي';

  Madhab get toAdhan =>
      this == AsrMadhab.shafi ? Madhab.shafi : Madhab.hanafi;

  static AsrMadhab fromIndex(int index) =>
      index == 1 ? AsrMadhab.hanafi : AsrMadhab.shafi;
}

/// Supported prayer-time calculation methods (subset most relevant to Yemen).
enum PrayerCalcMethod {
  muslimWorldLeague,
  ummAlQura,
  egyptian,
  karachi,
  northAmerica,
}

extension PrayerCalcMethodInfo on PrayerCalcMethod {
  String get nameAr {
    switch (this) {
      case PrayerCalcMethod.muslimWorldLeague:
        return 'رابطة العالم الإسلامي';
      case PrayerCalcMethod.ummAlQura:
        return 'أم القرى (مكة)';
      case PrayerCalcMethod.egyptian:
        return 'الهيئة المصرية';
      case PrayerCalcMethod.karachi:
        return 'جامعة كراتشي';
      case PrayerCalcMethod.northAmerica:
        return 'أمريكا الشمالية (ISNA)';
    }
  }

  CalculationParameters get toAdhanParameters {
    switch (this) {
      case PrayerCalcMethod.muslimWorldLeague:
        return CalculationMethod.muslim_world_league.getParameters();
      case PrayerCalcMethod.ummAlQura:
        return CalculationMethod.umm_al_qura.getParameters();
      case PrayerCalcMethod.egyptian:
        return CalculationMethod.egyptian.getParameters();
      case PrayerCalcMethod.karachi:
        return CalculationMethod.karachi.getParameters();
      case PrayerCalcMethod.northAmerica:
        return CalculationMethod.north_america.getParameters();
    }
  }

  static PrayerCalcMethod fromIndex(int index) {
    if (index >= 0 && index < PrayerCalcMethod.values.length) {
      return PrayerCalcMethod.values[index];
    }
    return PrayerCalcMethod.ummAlQura;
  }
}

/// Immutable holder for all user-configurable application settings.
class AppSettings {
  const AppSettings({
    this.latitude = AppConstants.defaultLatitude,
    this.longitude = AppConstants.defaultLongitude,
    this.cityName = AppConstants.defaultCityName,
    this.method = PrayerCalcMethod.ummAlQura,
    this.madhab = AsrMadhab.shafi,
    this.notificationsEnabled = true,
    this.useDeviceLocation = false,
    this.themeMode = ThemeMode.system,
  });

  final double latitude;
  final double longitude;
  final String cityName;
  final PrayerCalcMethod method;
  final AsrMadhab madhab;
  final bool notificationsEnabled;
  final bool useDeviceLocation;
  final ThemeMode themeMode;

  AppSettings copyWith({
    double? latitude,
    double? longitude,
    String? cityName,
    PrayerCalcMethod? method,
    AsrMadhab? madhab,
    bool? notificationsEnabled,
    bool? useDeviceLocation,
    ThemeMode? themeMode,
  }) {
    return AppSettings(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      cityName: cityName ?? this.cityName,
      method: method ?? this.method,
      madhab: madhab ?? this.madhab,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      useDeviceLocation: useDeviceLocation ?? this.useDeviceLocation,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
