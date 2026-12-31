import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';

class AppLanguageOption {
  final String code;
  final String nativeName;
  final String englishName;

  const AppLanguageOption({
    required this.code,
    required this.nativeName,
    required this.englishName,
  });
}

const List<AppLanguageOption> supportedAppLanguages = [
  AppLanguageOption(code: 'en', nativeName: 'English', englishName: 'English'),
  AppLanguageOption(code: 'hi', nativeName: 'हिन्दी', englishName: 'Hindi'),
  AppLanguageOption(code: 'mr', nativeName: 'मराठी', englishName: 'Marathi'),
];

class LocaleNotifier extends Notifier<Locale> {
  static const String _prefLocaleKey = 'user_preferred_locale';

  @override
  Locale build() {
    try {
      final prefs = ref.read(sharedPreferencesProvider);
      final savedCode = (prefs.getString(_prefLocaleKey) ?? 'en').trim().toLowerCase();
      // Asynchronously hydrate user's cloud preference so language follows across devices.
      Future.microtask(syncFromCloud);
      if (savedCode == 'hi' || savedCode == 'mr') {
        return Locale(savedCode);
      }
    } catch (_) {
      // Fallback safely when sharedPreferencesProvider is not overridden in widget tests.
      _loadLocale();
    }
    return const Locale('en');
  }

  /// Syncs `users/{uid}.preferredLanguage` from Firestore to keep language
  /// consistent across Android, iOS, and Web logins.
  Future<void> syncFromCloud() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || uid.isEmpty) return;
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final raw = (doc.data()?['preferredLanguage'] ?? '').toString().trim().toLowerCase();
      if (raw != 'en' && raw != 'hi' && raw != 'mr') return;
      if (state.languageCode != raw) {
        state = Locale(raw);
      }
      SharedPreferences prefs;
      try {
        prefs = ref.read(sharedPreferencesProvider);
      } catch (_) {
        prefs = await SharedPreferences.getInstance();
      }
      await prefs.setString(_prefLocaleKey, raw);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[LocaleNotifier] syncFromCloud failed: $e');
      }
    }
  }

  Future<void> _loadLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = (prefs.getString(_prefLocaleKey) ?? 'en').trim().toLowerCase();
      if (savedCode == 'hi' || savedCode == 'mr') {
        state = Locale(savedCode);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[LocaleNotifier] _loadLocale failed: $e');
      }
    }
  }

  Future<void> setLocale(String languageCode) async {
    final normalized = (languageCode == 'hi' || languageCode == 'mr') ? languageCode : 'en';
    state = Locale(normalized);

    try {
      SharedPreferences prefs;
      try {
        prefs = ref.read(sharedPreferencesProvider);
      } catch (_) {
        prefs = await SharedPreferences.getInstance();
      }
      await prefs.setString(_prefLocaleKey, normalized);

      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set({'preferredLanguage': normalized}, SetOptions(merge: true))
            .catchError((Object e) {
          if (kDebugMode) {
            debugPrint('[LocaleNotifier] setLocale cloud sync failed: $e');
          }
        });
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[LocaleNotifier] setLocale failed: $e');
      }
    }
  }

  static String displayNameFor(String code) {
    return supportedAppLanguages
        .firstWhere((l) => l.code == code, orElse: () => supportedAppLanguages.first)
        .nativeName;
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(() {
  return LocaleNotifier();
});
