import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/config/tenant_config.dart';

class ResolvedTenantConfig {
  final String tenantId;
  final String libraryId;
  final String appName;
  final String joinCode;
  final String host;
  final Map<String, String> firebaseOptions;

  const ResolvedTenantConfig({
    required this.tenantId,
    required this.libraryId,
    required this.appName,
    this.joinCode = '',
    this.host = '',
    this.firebaseOptions = const {},
  });

  bool get usesDedicatedFirebase =>
      firebaseOptions['projectId'] != null &&
      firebaseOptions['projectId']!.isNotEmpty &&
      firebaseOptions['apiKey'] != null &&
      firebaseOptions['apiKey']!.isNotEmpty &&
      firebaseOptions['appId'] != null &&
      firebaseOptions['appId']!.isNotEmpty;

  Map<String, dynamic> toJson() => {
        'tenantId': tenantId,
        'libraryId': libraryId,
        'appName': appName,
        'joinCode': joinCode,
        'host': host,
        'firebaseOptions': firebaseOptions,
      };

  factory ResolvedTenantConfig.fromJson(Map<String, dynamic> json) {
    final rawOpts = json['firebaseOptions'];
    final opts = <String, String>{};
    if (rawOpts is Map) {
      rawOpts.forEach((k, v) {
        if (v != null && v.toString().isNotEmpty) {
          opts[k.toString()] = v.toString();
        }
      });
    }
    return ResolvedTenantConfig(
      tenantId: (json['tenantId'] ?? '').toString(),
      libraryId: (json['libraryId'] ?? TenantConfig.defaultLibraryId).toString(),
      appName: (json['appName'] ?? TenantConfig.appName).toString(),
      joinCode: (json['joinCode'] ?? '').toString(),
      host: (json['host'] ?? '').toString(),
      firebaseOptions: opts,
    );
  }
}

/// Resolves the active tenant config at startup from Web hostname (`Uri.base.host`)
/// or persisted Join Code (`SharedPreferences`), falling back cleanly to
/// Cozy Corner `[DEFAULT]` when no custom tenant is bound.
class RuntimeTenantResolver {
  RuntimeTenantResolver._();

  static const String _prefTenantKey = 'resolved_tenant_config_v1';
  static const String _prefJoinCodeKey = 'resolved_tenant_join_code';

  static String? detectCustomWebHost() {
    if (!kIsWeb) return null;
    final host = Uri.base.host.trim().toLowerCase();
    if (host.isEmpty ||
        host == 'localhost' ||
        host == '127.0.0.1' ||
        host == TenantConfig.webHost.toLowerCase()) {
      return null;
    }
    return host;
  }

  static Future<void> saveJoinCode(String code) async {
    final normalized = code.trim().toUpperCase();
    final prefs = await SharedPreferences.getInstance();
    if (normalized.isEmpty) {
      await prefs.remove(_prefJoinCodeKey);
    } else {
      await prefs.setString(_prefJoinCodeKey, normalized);
    }
  }

  static Future<String?> getSavedJoinCode() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefJoinCodeKey);
    return (code != null && code.trim().isNotEmpty) ? code.trim().toUpperCase() : null;
  }

  static Future<void> cacheResolvedTenant(ResolvedTenantConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefTenantKey, jsonEncode(config.toJson()));
  }

  static Future<ResolvedTenantConfig?> loadCachedTenant() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefTenantKey);
      if (raw == null || raw.isEmpty) return null;
      return ResolvedTenantConfig.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}
