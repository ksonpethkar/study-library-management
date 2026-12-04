import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service to keep the Android Home Screen AppWidget in sync with live seat occupancy
class SeatWidgetService {
  static const _channel = MethodChannel('study_library/app_widget');

  /// Updates the Android Home Screen AppWidget with current seat counts
  static Future<void> updateSeatCounts({
    required int occupied,
    required int total,
    String libraryName = 'Study Library',
  }) async {
    try {
      // 1. Save to SharedPreferences so widget can read upon system reboot or periodic alarm
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('widget_role', 'admin');
      await prefs.setInt('widget_occupied_seats', occupied);
      await prefs.setInt('widget_total_seats', total);
      await prefs.setString('widget_library_name', libraryName);

      // 2. If running on native Android, trigger instant RemoteViews refresh
      if (!kIsWeb && Platform.isAndroid) {
        await _channel.invokeMethod('updateSeatWidget', {
          'occupied': occupied,
          'total': total,
          'libraryName': libraryName,
        });
      }
    } catch (e) {
      if (kDebugMode) debugPrint('SeatWidget update error: $e');
    }
  }

  /// Updates the Android Home Screen AppWidget for a signed-in Student
  static Future<void> updateStudentPassWidget({
    required String studentName,
    required String deskLabel,
    required int? daysRemaining,
    String libraryName = 'Study Library',
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('widget_role', 'student');
      await prefs.setString('widget_student_name', studentName);
      await prefs.setString('widget_student_desk', deskLabel);
      await prefs.setInt('widget_student_days_left', daysRemaining ?? -999);
      await prefs.setString('widget_library_name', libraryName);

      if (!kIsWeb && Platform.isAndroid) {
        await _channel.invokeMethod('updateStudentWidget', {
          'studentName': studentName,
          'deskLabel': deskLabel,
          'daysRemaining': daysRemaining ?? -999,
          'libraryName': libraryName,
        });
      }
    } catch (e) {
      if (kDebugMode) debugPrint('StudentWidget update error: $e');
    }
  }

  /// Clears role-specific widget data on sign-out
  static Future<void> clearWidget() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('widget_role', 'none');
      await prefs.remove('widget_occupied_seats');
      await prefs.remove('widget_total_seats');
      await prefs.remove('widget_student_name');
      await prefs.remove('widget_student_desk');
      await prefs.remove('widget_student_days_left');

      if (!kIsWeb && Platform.isAndroid) {
        await _channel.invokeMethod('clearWidget');
      }
    } catch (e) {
      if (kDebugMode) debugPrint('SeatWidget clear error: $e');
    }
  }
}
