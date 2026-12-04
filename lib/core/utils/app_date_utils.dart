import 'package:intl/intl.dart';

class AppDateUtils {
  static const String _dateFormat = 'dd/MM/yyyy';
  static const String _dateTimeFormat = 'dd/MM/yyyy hh:mm a';

  /// Formats date to DD/MM/YYYY for Indian locale
  static String formatDate(DateTime date) {
    return DateFormat(_dateFormat).format(date);
  }

  /// Formats datetime to DD/MM/YYYY hh:mm a
  static String formatDateTime(DateTime date) {
    return DateFormat(_dateTimeFormat).format(date);
  }

  /// Parses Indian date format string to DateTime
  static DateTime? parseDate(String dateString) {
    try {
      return DateFormat(_dateFormat).parseStrict(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Calculates age based on Date of Birth
  static int calculateAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month || (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }

  /// Checks if a date has expired
  static bool isExpired(DateTime expiryDate) {
    return DateTime.now().isAfter(expiryDate);
  }

  /// Returns calendar days until the expiry date (midnight-normalized)
  static int daysUntilExpiry(DateTime expiryDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final end = DateTime(expiryDate.year, expiryDate.month, expiryDate.day);
    return end.difference(today).inDays;
  }

  /// Resolves the effective grace period days from `settings/grace_period`.
  /// Checks `planOverrides[planId]` first, then `defaultDays` (with legacy key fallbacks).
  static int resolveGraceDays(
    Map<String, dynamic>? graceSettings, {
    String? planId,
    int fallback = 3,
  }) {
    if (graceSettings != null) {
      if (planId != null && planId.isNotEmpty) {
        final overrides = graceSettings['planOverrides'];
        if (overrides is Map && overrides[planId] != null) {
          final v = overrides[planId];
          final parsed = v is num ? v.toInt() : (v is String ? int.tryParse(v) : null);
          // Ignore legacy 0 overrides written by PlanRepository default so library defaultDays applies
          if (parsed != null && parsed > 0) return parsed;
        }
      }
      final raw = graceSettings['defaultDays'] ??
          graceSettings['gracePeriodDays'] ??
          graceSettings['defaultGraceDays'];
      if (raw is num) return raw.toInt();
      if (raw is String) {
        final parsed = int.tryParse(raw);
        if (parsed != null) return parsed;
      }
    }
    return fallback;
  }

  /// Gets the end date of the grace period
  static DateTime getGracePeriodEnd(DateTime expiryDate, int graceDays) {
    return expiryDate.add(Duration(days: graceDays));
  }

  /// Checks if currently in grace period
  static bool isInGracePeriod(DateTime expiryDate, int graceDays) {
    final now = DateTime.now();
    final graceEnd = getGracePeriodEnd(expiryDate, graceDays);
    return now.isAfter(expiryDate) && now.isBefore(graceEnd);
  }

  /// Returns relative time string like "2 days ago", "just now"
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? "minute" : "minutes"} ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ${difference.inHours == 1 ? "hour" : "hours"} ago';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} ${difference.inDays == 1 ? "day" : "days"} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? "month" : "months"} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? "year" : "years"} ago';
    }
  }
}
