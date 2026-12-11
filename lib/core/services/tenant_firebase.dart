import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Central multi-project Firebase accessor.
///
/// Defaults to `[DEFAULT]` (Cozy Corner) so existing single-project behavior
/// stays 100% unchanged, while allowing runtime binding to any dedicated
/// tenant `FirebaseApp` initialized via `Firebase.initializeApp(name: ...)`.
class TenantFirebase {
  TenantFirebase._();

  static FirebaseApp? _boundApp;

  /// Binds all subsequent `TenantFirebase.db` and `TenantFirebase.auth` calls
  /// to a dedicated tenant [FirebaseApp].
  static void bindTenantApp(FirebaseApp app) {
    _boundApp = app;
  }

  /// Resets back to the `[DEFAULT]` Firebase app.
  static void resetToDefault() {
    _boundApp = null;
  }

  static bool get isUsingCustomApp => _boundApp != null;

  static FirebaseApp get app => _boundApp ?? Firebase.app();

  static FirebaseFirestore get db =>
      _boundApp != null ? FirebaseFirestore.instanceFor(app: _boundApp!) : FirebaseFirestore.instance;

  static FirebaseAuth get auth =>
      _boundApp != null ? FirebaseAuth.instanceFor(app: _boundApp!) : FirebaseAuth.instance;
}

final tenantFirestoreProvider = Provider<FirebaseFirestore>((ref) => TenantFirebase.db);

final tenantAuthProvider = Provider<FirebaseAuth>((ref) => TenantFirebase.auth);
