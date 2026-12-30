import 'package:flutter/material.dart';

/// Deterministic, offline-safe initials avatar for students who have not yet
/// uploaded a profile photo. Avoids duplicate placeholder collisions and
/// requires zero Firebase Storage space.
class StudentInitialsAvatar extends StatelessWidget {
  final String name;
  final String? seed;
  final double radius;
  final double? fontSize;

  const StudentInitialsAvatar({
    super.key,
    required this.name,
    this.seed,
    this.radius = 22,
    this.fontSize,
  });

  static const List<List<Color>> _palettes = [
    [Color(0xFF0F766E), Color(0xFF14B8A6)],
    [Color(0xFF1D4ED8), Color(0xFF60A5FA)],
    [Color(0xFF6D28D9), Color(0xFFA78BFA)],
    [Color(0xFFB45309), Color(0xFFF59E0B)],
    [Color(0xFFBE185D), Color(0xFFF472B6)],
    [Color(0xFF047857), Color(0xFF34D399)],
    [Color(0xFF0369A1), Color(0xFF38BDF8)],
    [Color(0xFF4338CA), Color(0xFF818CF8)],
  ];

  /// Extracts up to 2 uppercase initials (e.g. "Vikrant Dhondge" -> "VD").
  static String initialsFromName(String raw) {
    final cleaned = raw.trim();
    if (cleaned.isEmpty) return '?';
    final parts = cleaned.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Picks a stable gradient palette based on name + optional student ID.
  static List<Color> paletteFor(String name, {String? seed}) {
    final key = '${name.trim().toLowerCase()}_${(seed ?? '').trim()}';
    var hash = 0;
    for (var i = 0; i < key.length; i++) {
      hash = (hash * 31 + key.codeUnitAt(i)) & 0x7fffffff;
    }
    return _palettes[hash % _palettes.length];
  }

  @override
  Widget build(BuildContext context) {
    final colors = paletteFor(name, seed: seed);
    final initials = initialsFromName(name);
    final effectiveFontSize = fontSize ?? (radius * 0.72);

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: effectiveFontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
