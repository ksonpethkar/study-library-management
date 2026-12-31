import 'package:cloud_firestore/cloud_firestore.dart';

/// Spark-tier live dashboard summary & aggregation service.
///
/// Uses Firestore `.count().get()` aggregation queries (1 read per 1,000 docs)
/// and maintains a single lightweight summary document at:
///   `libraries/{libraryId}/meta/dashboard_stats`
///
/// Dashboards can listen to that 1 single document for instant real-time KPI
/// updates instead of keeping multiple full-collection `.snapshots()` open.
class DashboardStatsService {
  final FirebaseFirestore _firestore;

  DashboardStatsService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _statsDoc(String libraryId) => _firestore
      .collection('libraries')
      .doc(libraryId)
      .collection('meta')
      .doc('dashboard_stats');

  /// Single-document live stream (1 read per update instead of hundreds).
  Stream<Map<String, dynamic>> streamStats(String libraryId) {
    if (libraryId.isEmpty) {
      return Stream<Map<String, dynamic>>.value(const {}).asBroadcastStream();
    }
    return _statsDoc(libraryId)
        .snapshots()
        .handleError((_) {})
        .map((snap) => snap.data() ?? <String, dynamic>{});
  }

  /// Recomputes live KPI counts using low-cost `.count().get()` aggregations
  /// and writes them into `libraries/{libraryId}/meta/dashboard_stats`.
  Future<Map<String, dynamic>> syncCounts(String libraryId) async {
    if (libraryId.isEmpty) return const {};
    final libRef = _firestore.collection('libraries').doc(libraryId);

    final results = await Future.wait([
      libRef.collection('students').count().get(),
      libRef
          .collection('students')
          .where('membershipStatus', isEqualTo: 'active')
          .count()
          .get(),
      libRef
          .collection('requests')
          .where('status', whereIn: ['pending', 'payment_pending', 'desk_payment_pending'])
          .count()
          .get(),
      libRef
          .collection('feedback')
          .where('status', isEqualTo: 'open')
          .count()
          .get(),
    ]);

    final payload = <String, dynamic>{
      'totalStudents': results[0].count ?? 0,
      'activeStudents': results[1].count ?? 0,
      'pendingRequests': results[2].count ?? 0,
      'openFeedback': results[3].count ?? 0,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    await _statsDoc(libraryId).set(payload, SetOptions(merge: true));
    return payload;
  }

  /// Lightweight atomic delta update to include inside existing WriteBatch calls.
  void incrementInBatch(
    WriteBatch batch,
    String libraryId, {
    int totalStudentsDelta = 0,
    int activeStudentsDelta = 0,
    int pendingRequestsDelta = 0,
    double todayRevenueDelta = 0,
  }) {
    if (libraryId.isEmpty) return;
    final updates = <String, dynamic>{
      if (totalStudentsDelta != 0) 'totalStudents': FieldValue.increment(totalStudentsDelta),
      if (activeStudentsDelta != 0) 'activeStudents': FieldValue.increment(activeStudentsDelta),
      if (pendingRequestsDelta != 0) 'pendingRequests': FieldValue.increment(pendingRequestsDelta),
      if (todayRevenueDelta != 0) 'todayRevenue': FieldValue.increment(todayRevenueDelta),
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (updates.length > 1) {
      batch.set(_statsDoc(libraryId), updates, SetOptions(merge: true));
    }
  }
}
