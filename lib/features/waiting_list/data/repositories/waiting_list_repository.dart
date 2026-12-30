import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/constants/firestore_paths.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/models/waiting_list_model.dart';

class WaitingListRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addToWaitingList(String libraryId, WaitingListEntry entry) async {
    final docRef = _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .doc();

    final newEntry = entry.copyWith(id: docRef.id, createdAt: DateTime.now());
    await docRef.set(newEntry.toJson());
  }

  Future<void> removeFromWaitingList(String libraryId, String entryId) async {
    await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .doc(entryId)
        .delete();
  }

  Stream<List<WaitingListEntry>> getWaitingList(String libraryId) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .snapshots()
        .map((snapshot) {
      final list = snapshot.docs
          .map((doc) =>
              WaitingListEntry.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
      list.sort((a, b) {
        final pa = a.position > 0 ? a.position : 999999;
        final pb = b.position > 0 ? b.position : 999999;
        final cmp = pa.compareTo(pb);
        if (cmp != 0) return cmp;
        final da = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final db = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return da.compareTo(db);
      });
      // Deduplicate by studentId or normalized phone (keep earliest/highest-priority entry)
      final seenKeys = <String>{};
      final uniqueList = <WaitingListEntry>[];
      for (final entry in list) {
        final key = entry.studentId.trim().isNotEmpty
            ? 'sid:${entry.studentId.trim()}'
            : 'ph:${entry.studentPhone.replaceAll(RegExp(r'\D'), '')}';
        if (key == 'ph:' || seenKeys.add(key)) {
          uniqueList.add(entry);
        }
      }
      return uniqueList;
    });
  }

  /// Reassigns exact sequential positions (1..N) after moving an entry to [targetPosition].
  Future<void> reorderEntry({
    required String libraryId,
    required List<WaitingListEntry> currentList,
    required String entryId,
    required int targetPosition,
  }) async {
    final mutable = List<WaitingListEntry>.from(currentList);
    final oldIdx = mutable.indexWhere((e) => e.id == entryId);
    if (oldIdx == -1) return;
    final item = mutable.removeAt(oldIdx);
    final newIdx = (targetPosition - 1).clamp(0, mutable.length);
    mutable.insert(newIdx, item);

    final col = _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList);
    final batch = _firestore.batch();
    for (int i = 0; i < mutable.length; i++) {
      batch.update(col.doc(mutable[i].id), {
        'position': i + 1,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  Future<void> notifyEntry(String libraryId, String entryId) async {
    await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .doc(entryId)
        .update({'notifiedAt': FieldValue.serverTimestamp()});
  }

  Future<void> notifyNextInLine(String libraryId) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .orderBy('createdAt')
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      final entryId = snapshot.docs.first.id;
      await notifyEntry(libraryId, entryId);
    }
  }

  Future<int> getPosition(String libraryId, String studentId) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.waitingList)
        .orderBy('createdAt')
        .get();

    for (int i = 0; i < snapshot.docs.length; i++) {
      if (snapshot.docs[i].data()['studentId'] == studentId) {
        return i + 1;
      }
    }
    return -1;
  }
}

final waitingListRepositoryProvider = Provider<WaitingListRepository>((ref) {
  return WaitingListRepository();
});

final waitingListStreamProvider =
    StreamProvider.autoDispose<List<WaitingListEntry>>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) {
    return Stream<List<WaitingListEntry>>.value([]).asBroadcastStream();
  }
  return ref.watch(waitingListRepositoryProvider).getWaitingList(libraryId);
});

/// Immutable snapshot of a student's live position & status in the waiting queue
class StudentQueueInfo {
  final WaitingListEntry entry;
  final int position;
  final int totalInQueue;
  final bool isSeatReady;
  final String? suggestedSeatLabel;

  const StudentQueueInfo({
    required this.entry,
    required this.position,
    required this.totalInQueue,
    required this.isSeatReady,
    this.suggestedSeatLabel,
  });
}

/// Real-time stream of the current student's / prospective user's active waiting list entry.
/// Matches against studentId, Auth UID, phone numbers, and email.
final studentWaitingQueueProvider =
    StreamProvider.autoDispose<StudentQueueInfo?>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  final student = ref.watch(currentStudentProvider).value;
  final user = FirebaseAuth.instance.currentUser;
  final uid = user?.uid ?? '';
  final email = (user?.email ?? '').trim().toLowerCase();

  if (libraryId == null || libraryId.isEmpty) {
    return Stream<StudentQueueInfo?>.value(null).asBroadcastStream();
  }

  return ref
      .watch(waitingListRepositoryProvider)
      .getWaitingList(libraryId)
      .map((entries) {
    final activeWaiting = entries.where((e) => e.status == 'waiting').toList();

    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];
      if (entry.status != 'waiting' && entry.status != 'offered') continue;

      final sId = entry.studentId;
      final sPhone = entry.studentPhone.replaceAll(RegExp(r'\D'), '');
      final myPhone = (student?.phone ?? '').replaceAll(RegExp(r'\D'), '');
      final userPhone = (user?.phoneNumber ?? '').replaceAll(RegExp(r'\D'), '');
      final myStudentId = student?.id ?? '';
      final myStudentUserId = (student?.userId ?? '').toString();

      bool isMatch = false;
      if (myStudentId.isNotEmpty && sId == myStudentId) isMatch = true;
      if (uid.isNotEmpty && sId == uid) isMatch = true;
      if (myStudentUserId.isNotEmpty && sId == myStudentUserId) isMatch = true;
      if (myPhone.isNotEmpty && sPhone.isNotEmpty && (myPhone == sPhone || myPhone.endsWith(sPhone) || sPhone.endsWith(myPhone))) {
        isMatch = true;
      }
      if (userPhone.isNotEmpty && sPhone.isNotEmpty && (userPhone == sPhone || userPhone.endsWith(sPhone) || sPhone.endsWith(userPhone))) {
        isMatch = true;
      }
      if (email.isNotEmpty && sId.trim().toLowerCase() == email) isMatch = true;
      // Never match phone numbers as substrings inside email addresses
      // (e.g. "sj98191@gmail.com" would falsely match any student with "98191" in their phone).

      if (isMatch) {
        final activeIdx = activeWaiting.indexWhere((e) => e.id == entry.id);
        final pos = entry.status == 'waiting'
            ? (activeIdx >= 0 ? activeIdx + 1 : 1)
            : 1;
        final totalActive = activeWaiting.isNotEmpty ? activeWaiting.length : 1;
        final effectiveSeatLabel = (entry.offeredSeatLabel != null &&
                entry.offeredSeatLabel!.isNotEmpty)
            ? entry.offeredSeatLabel
            : entry.suggestedSeatLabel;

        return StudentQueueInfo(
          entry: entry,
          position: pos,
          totalInQueue: totalActive,
          isSeatReady: effectiveSeatLabel != null && effectiveSeatLabel.isNotEmpty,
          suggestedSeatLabel: effectiveSeatLabel,
        );
      }
    }
    return null;
  });
});
