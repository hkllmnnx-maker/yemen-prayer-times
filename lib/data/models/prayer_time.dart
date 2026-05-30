import 'package:flutter/material.dart';

/// The five daily prayers plus sunrise (shuruq).
enum PrayerType { fajr, sunrise, dhuhr, asr, maghrib, isha }

extension PrayerTypeInfo on PrayerType {
  /// Arabic display name of the prayer.
  String get nameAr {
    switch (this) {
      case PrayerType.fajr:
        return 'الفجر';
      case PrayerType.sunrise:
        return 'الشروق';
      case PrayerType.dhuhr:
        return 'الظهر';
      case PrayerType.asr:
        return 'العصر';
      case PrayerType.maghrib:
        return 'المغرب';
      case PrayerType.isha:
        return 'العشاء';
    }
  }

  /// English display name of the prayer.
  String get nameEn {
    switch (this) {
      case PrayerType.fajr:
        return 'Fajr';
      case PrayerType.sunrise:
        return 'Sunrise';
      case PrayerType.dhuhr:
        return 'Dhuhr';
      case PrayerType.asr:
        return 'Asr';
      case PrayerType.maghrib:
        return 'Maghrib';
      case PrayerType.isha:
        return 'Isha';
    }
  }

  /// An icon representing the prayer / time of day.
  IconData get icon {
    switch (this) {
      case PrayerType.fajr:
        return Icons.bedtime_outlined;
      case PrayerType.sunrise:
        return Icons.wb_twilight;
      case PrayerType.dhuhr:
        return Icons.wb_sunny_outlined;
      case PrayerType.asr:
        return Icons.wb_cloudy_outlined;
      case PrayerType.maghrib:
        return Icons.brightness_4_outlined;
      case PrayerType.isha:
        return Icons.nightlight_outlined;
    }
  }

  /// Whether this entry is an actual obligatory prayer (sunrise is not).
  bool get isPrayer => this != PrayerType.sunrise;
}

/// Represents a single prayer entry with its scheduled time.
class PrayerTime {
  const PrayerTime({
    required this.type,
    required this.time,
  });

  final PrayerType type;
  final DateTime time;

  String get nameAr => type.nameAr;
  String get nameEn => type.nameEn;
  IconData get icon => type.icon;
}
