import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/config/tenant_config.dart';

class SettingsRepository {
  final FirebaseFirestore _firestore;
  static const Duration _cacheTtl = Duration(minutes: 30);

  SettingsRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _settingsDoc(String libraryId, String docName) =>
      _firestore.collection('libraries').doc(libraryId).collection('settings').doc(docName);

  String _cacheKey(String libraryId, String docName) => 'cached_setting_${libraryId}_$docName';
  String _cacheTsKey(String libraryId, String docName) => 'cached_setting_ts_${libraryId}_$docName';

  Object? _toEncodable(Object? value) {
    if (value is Timestamp) return value.toDate().toIso8601String();
    if (value is DateTime) return value.toIso8601String();
    return value?.toString();
  }

  Future<Map<String, dynamic>?> _readCache(String libraryId, String docName, {bool ignoreTtl = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ts = prefs.getInt(_cacheTsKey(libraryId, docName)) ?? 0;
      if (!ignoreTtl && DateTime.now().millisecondsSinceEpoch - ts > _cacheTtl.inMilliseconds) {
        return null;
      }
      final raw = prefs.getString(_cacheKey(libraryId, docName));
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {}
    return null;
  }

  Future<void> _writeCache(String libraryId, String docName, Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey(libraryId, docName), jsonEncode(data, toEncodable: _toEncodable));
      await prefs.setInt(_cacheTsKey(libraryId, docName), DateTime.now().millisecondsSinceEpoch);
    } catch (_) {}
  }

  /// Spark-tier optimized settings loader:
  /// 1. Serves cached JSON immediately from SharedPreferences (0 Firestore reads if within 30m TTL).
  /// 2. Falls back to a single .get() instead of keeping 5 permanent .snapshots() listeners open.
  Stream<Map<String, dynamic>> streamSetting(String libraryId, String docName) async* {
    final allowDemoGuest = TenantConfig.isDemoMode && libraryId == 'demo_library';
    if (libraryId.isEmpty || (!allowDemoGuest && FirebaseAuth.instance.currentUser == null)) {
      yield {};
      return;
    }

    final cachedFresh = await _readCache(libraryId, docName);
    if (cachedFresh != null) {
      yield cachedFresh;
      return;
    }

    // Serve stale cache immediately while fetching latest once
    final cachedStale = await _readCache(libraryId, docName, ignoreTtl: true);
    if (cachedStale != null) {
      yield cachedStale;
    }

    try {
      final doc = await _settingsDoc(libraryId, docName).get();
      final data = (doc.exists && doc.data() != null) ? doc.data()! : <String, dynamic>{};
      await _writeCache(libraryId, docName, data);
      yield data;
    } catch (_) {
      if (cachedStale == null) yield {};
    }
  }

  Future<Map<String, dynamic>?> getSetting(String libraryId, String docName, {bool forceRefresh = false}) async {
    if (libraryId.isEmpty) return null;
    if (!forceRefresh) {
      final cached = await _readCache(libraryId, docName);
      if (cached != null) return cached;
    }
    final doc = await _settingsDoc(libraryId, docName).get();
    final data = doc.data();
    if (data != null) await _writeCache(libraryId, docName, data);
    return data;
  }

  Future<void> saveSetting(
    String libraryId,
    String docName,
    Map<String, dynamic> data, {
    bool merge = true,
  }) async {
    if (libraryId.isEmpty) return;
    await _settingsDoc(libraryId, docName).set(data, SetOptions(merge: merge));
    if (merge) {
      final existing = await _readCache(libraryId, docName, ignoreTtl: true) ?? <String, dynamic>{};
      await _writeCache(libraryId, docName, {...existing, ...data});
    } else {
      await _writeCache(libraryId, docName, data);
    }
  }

  /// Clears all cached settings JSON and timestamps for the given library.
  Future<void> clearCacheForLibrary(String libraryId) async {
    if (libraryId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final prefix = 'cached_setting_${libraryId}_';
      final tsPrefix = 'cached_setting_ts_${libraryId}_';
      final keysToRemove = prefs
          .getKeys()
          .where((k) => k.startsWith(prefix) || k.startsWith(tsPrefix))
          .toList();
      for (final key in keysToRemove) {
        await prefs.remove(key);
      }
    } catch (_) {}
  }
}
