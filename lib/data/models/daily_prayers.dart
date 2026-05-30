import 'prayer_time.dart';

/// Holds the prayer schedule for a single day along with the location label.
class DailyPrayers {
  DailyPrayers({
    required this.date,
    required this.prayers,
    required this.locationName,
  });

  final DateTime date;
  final List<PrayerTime> prayers;
  final String locationName;

  /// Returns the next upcoming prayer relative to [now], or null if all
  /// prayers for the day have passed.
  PrayerTime? nextPrayer([DateTime? now]) {
    final DateTime reference = now ?? DateTime.now();
    for (final PrayerTime p in prayers) {
      if (!p.type.isPrayer) continue; // skip sunrise
      if (p.time.isAfter(reference)) {
        return p;
      }
    }
    return null;
  }

  /// Returns the current (most recently started) prayer relative to [now].
  PrayerTime? currentPrayer([DateTime? now]) {
    final DateTime reference = now ?? DateTime.now();
    PrayerTime? current;
    for (final PrayerTime p in prayers) {
      if (!p.type.isPrayer) continue;
      if (!p.time.isAfter(reference)) {
        current = p;
      }
    }
    return current;
  }

  /// Convenience getters for individual prayers.
  PrayerTime get fajr =>
      prayers.firstWhere((p) => p.type == PrayerType.fajr);
  PrayerTime get sunrise =>
      prayers.firstWhere((p) => p.type == PrayerType.sunrise);
  PrayerTime get dhuhr =>
      prayers.firstWhere((p) => p.type == PrayerType.dhuhr);
  PrayerTime get asr =>
      prayers.firstWhere((p) => p.type == PrayerType.asr);
  PrayerTime get maghrib =>
      prayers.firstWhere((p) => p.type == PrayerType.maghrib);
  PrayerTime get isha =>
      prayers.firstWhere((p) => p.type == PrayerType.isha);
}
