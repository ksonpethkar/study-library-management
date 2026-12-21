import 'package:flutter/material.dart';

/// Centralized motion tokens for Cozy Corner / StudyHub.
///
/// Use these durations and curves instead of hardcoded values so every tap,
/// transition, and state swap feels crisp, cohesive, and instant.
class AppMotion {
  AppMotion._();

  // Durations
  static const Duration pressDown = Duration(milliseconds: 80);
  static const Duration pressRelease = Duration(milliseconds: 140);
  static const Duration stateSwap = Duration(milliseconds: 180);
  static const Duration pageForward = Duration(milliseconds: 240);
  static const Duration pageReverse = Duration(milliseconds: 200);
  static const Duration modalForward = Duration(milliseconds: 260);
  static const Duration modalReverse = Duration(milliseconds: 210);
  static const Duration fadeThrough = Duration(milliseconds: 240);
  static const Duration iconMorph = Duration(milliseconds: 220);

  // Curves
  static const Curve standard = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
  static const Curve springRelease = Curves.easeOutBack;
  static const Curve gentle = Curves.easeOut;

  /// Returns `true` when the platform requests reduced motion.
  static bool reduceMotion(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);
}
