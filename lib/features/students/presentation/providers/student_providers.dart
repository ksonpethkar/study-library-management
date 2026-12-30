import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/features/students/data/repositories/student_repository.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';

final studentRepositoryProvider = Provider<StudentRepository>((ref) {
  return StudentRepository();
});

/// Strips large base64 image payloads before persisting StudentModel to SharedPreferences
/// so Android StandardMessageCodec.writeBytes never hits OutOfMemoryError.
Map<String, dynamic> _sanitizeStudentCacheJson(StudentModel model) {
  final map = model.toJson();
  for (final key in const ['photoUrl', 'govIdFrontUrl', 'govIdBackUrl']) {
    final val = map[key];
    if (val is String && (val.startsWith('data:image') || val.length > 4096)) {
      map.remove(key);
    }
  }
  return map;
}

/// Stream all students for the current library
final studentsStreamProvider = StreamProvider<List<StudentModel>>((ref) {
  final repository = ref.watch(studentRepositoryProvider);
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  if (libraryId.isEmpty) return Stream<List<StudentModel>>.value([]).asBroadcastStream();
  return repository.getStudents(libraryId);
});

/// Stream students by libraryId (family variant)
final studentsProvider = StreamProvider.family<List<StudentModel>, String>((ref, libraryId) {
  final repository = ref.watch(studentRepositoryProvider);
  return repository.getStudents(libraryId);
});

final studentCountProvider = FutureProvider.family<int, String>((ref, libraryId) {
  final repository = ref.watch(studentRepositoryProvider);
  return repository.getStudentCount(libraryId);
});

final expiringStudentsProvider = FutureProvider.family<List<StudentModel>, Map<String, dynamic>>((ref, params) {
  final repository = ref.watch(studentRepositoryProvider);
  final libraryId = params['libraryId'] as String;
  final daysAhead = params['daysAhead'] as int;
  return repository.getExpiringStudents(libraryId, daysAhead);
});

/// Tracks student IDs whose receipts were already verified/healed in the current session
final Set<String> _healedStudentSessions = {};

/// Stream of the current logged-in student (matched by Auth UID first, then email fallback)
/// Yields cached StudentModel instantly (<5ms) for offline access in basements / low connectivity.
final currentStudentProvider = StreamProvider<StudentModel?>((ref) async* {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  final user = ref.watch(currentUserProvider) ?? FirebaseAuth.instance.currentUser;
  if (libraryId.isEmpty) {
    yield null;
    return;
  }
  if (user == null) {
    if (TenantConfig.isDemoMode && libraryId == 'demo_library') {
      await for (final snap in FirebaseFirestore.instance
          .collection('libraries')
          .doc('demo_library')
          .collection('students')
          .doc('demo_stu_1')
          .snapshots()) {
        if (snap.exists && snap.data() != null) {
          final data = Map<String, dynamic>.from(snap.data()!);
          data['id'] = snap.id;
          yield StudentModel.fromJson(data);
        } else {
          yield null;
        }
      }
      return;
    }
    yield null;
    return;
  }

  final uid = user.uid;
  final email = user.email?.trim().toLowerCase() ?? '';
  final cacheKey = 'offline_cached_student_${libraryId}_$uid';
  final docIdKey = 'cached_student_doc_id_${libraryId}_$uid';
  final prefs = ref.read(sharedPreferencesProvider);

  StudentModel? lastKnownModel;

  // 1. Instantly yield cached student for offline & instant launch (<5ms)
  try {
    final cachedJson = prefs.getString(cacheKey);
    if (cachedJson != null && cachedJson.isNotEmpty) {
      final Map<String, dynamic> data = jsonDecode(cachedJson);
      lastKnownModel = StudentModel.fromJson(data);
      yield lastKnownModel;
    }
  } catch (_) { /* intentionally silent */ }

  // 2. Direct Document Snapshot Stream (0 indexes required, maximum speed & resilience)
  // Check known doc ID sources in priority order:
  // a) Cached doc ID in SharedPreferences
  // b) Linked studentId in users/{uid}
  // c) Direct students/{uid} document existence
  String? knownDocId = prefs.getString(docIdKey);

  if (knownDocId == null || knownDocId.isEmpty) {
    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final sId = userDoc.data()?['studentId'] as String?;
      if (sId != null && sId.isNotEmpty) {
        knownDocId = sId;
        prefs.setString(docIdKey, sId).ignore();
      }
    } catch (_) {}
  }

  // If still unknown, check if students/{uid} directly exists (0 indexes required)
  if (knownDocId == null || knownDocId.isEmpty) {
    try {
      final directDoc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(uid)
          .get();
      if (directDoc.exists && directDoc.data() != null) {
        knownDocId = uid;
        prefs.setString(docIdKey, uid).ignore();
        FirebaseFirestore.instance.collection('users').doc(uid).set({
          'studentId': uid,
        }, SetOptions(merge: true)).ignore();
      }
    } catch (_) {}
  }

  if (knownDocId != null && knownDocId.isNotEmpty) {
    try {
      final docStream = FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .doc(knownDocId)
          .snapshots()
        .handleError((_) {});

      bool receivedDoc = false;
      await for (final docSnap in docStream.handleError((e) {
        debugPrint('currentStudentProvider direct docStream handled error: $e');
      })) {
        if (docSnap.exists && docSnap.data() != null) {
          receivedDoc = true;
          final model = StudentModel.fromJson({...docSnap.data()!, 'id': docSnap.id});
          lastKnownModel = model;
          if (model.userId != uid) {
            docSnap.reference.update({'userId': uid}).ignore();
          }
          try {
            await prefs.setString(cacheKey, jsonEncode(_sanitizeStudentCacheJson(model)));
          } catch (_) {}
          yield model;
        } else if (!receivedDoc) {
          // Document not found at this key; break to fallback
          break;
        } else {
          // Document was deleted by Admin after initial sync: purge stale cache and emit null
          lastKnownModel = null;
          try {
            await prefs.remove(cacheKey);
            await prefs.remove(docIdKey);
          } catch (_) {}
          yield null;
          return;
        }
      }
      if (receivedDoc) return;
    } catch (e) {
      debugPrint('currentStudentProvider direct docStream fallback: $e');
    }
  }

  // 3. Resilient Query Stream with Zero-Exception Absorption & Offline Fallback
  try {
    final stream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('students')
        .where('userId', isEqualTo: uid)
        .limit(1)
        .snapshots()
        .handleError((_) {});

    await for (final snap in stream.handleError((dynamic error) {
      debugPrint('currentStudentProvider query stream handled error: $error');
    })) {
      if (snap.docs.isNotEmpty) {
        final doc = snap.docs.first;
        final model = StudentModel.fromJson({...doc.data(), 'id': doc.id});
        lastKnownModel = model;
        prefs.setString(docIdKey, doc.id).ignore();
        FirebaseFirestore.instance.collection('users').doc(uid).set({
          'studentId': doc.id,
        }, SetOptions(merge: true)).ignore();

        if (model.userId != null && model.userId!.isNotEmpty && _healedStudentSessions.add('${libraryId}_${model.id}')) {
          ReceiptRepository().healStudentReceiptsAndPayments(libraryId, model.id, model.userId!).ignore();
        }
        try {
          await prefs.setString(cacheKey, jsonEncode(_sanitizeStudentCacheJson(model)));
        } catch (_) {}
        yield model;
      } else {
        break;
      }
    }
    if (lastKnownModel != null) return;
  } catch (err) {
    debugPrint('currentStudentProvider query error absorbed: $err');
  }

  // 4. Email fallback for admin-added students whose userId is not yet linked
  if (email.isNotEmpty) {
    try {
      final emailSnap = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('students')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();
      if (emailSnap.docs.isNotEmpty) {
        final doc = emailSnap.docs.first;
        doc.reference.update({'userId': uid}).ignore();
        prefs.setString(docIdKey, doc.id).ignore();
        FirebaseFirestore.instance.collection('users').doc(uid).set({
          'studentId': doc.id,
        }, SetOptions(merge: true)).ignore();

        final model = StudentModel.fromJson({...doc.data(), 'id': doc.id});
        lastKnownModel = model;
        if (uid.isNotEmpty) {
          ReceiptRepository().healStudentReceiptsAndPayments(libraryId, model.id, uid).ignore();
        }
        try {
          await prefs.setString(cacheKey, jsonEncode(_sanitizeStudentCacheJson(model)));
        } catch (_) {}
        yield model;
        // Continue streaming real-time updates from the matched student document
        await for (final liveSnap in doc.reference.snapshots().handleError((_) {})) {
          if (liveSnap.exists && liveSnap.data() != null) {
            final liveModel = StudentModel.fromJson({...liveSnap.data()!, 'id': liveSnap.id});
            lastKnownModel = liveModel;
            try {
              await prefs.setString(cacheKey, jsonEncode(_sanitizeStudentCacheJson(liveModel)));
            } catch (_) {}
            yield liveModel;
          } else {
            lastKnownModel = null;
            try {
              await prefs.remove(cacheKey);
              await prefs.remove(docIdKey);
            } catch (_) {}
            yield null;
            return;
          }
        }
        return;
      }
    } catch (e) {
      debugPrint('currentStudentProvider email fallback handled error: $e');
    }
  }

  // 5. Final Graceful Fallback: Never crash the UI with an unhandled exception
  yield lastKnownModel;
});

/// Stream of a specific student by studentId
final studentDetailProvider = StreamProvider.family<StudentModel?, String>((ref, studentId) {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  if (libraryId.isEmpty || studentId.isEmpty) return Stream<StudentModel?>.value(null).asBroadcastStream();

  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('students')
      .doc(studentId)
      .snapshots()
      .map((doc) {
    if (doc.exists && doc.data() != null) {
      return StudentModel.fromJson({...doc.data()!, 'id': doc.id});
    }
    return null;
  });
});

/// Real-time stream of the current student's active pending seat change request (if any)
final studentPendingSeatChangeProvider = StreamProvider<Map<String, dynamic>?>((ref) async* {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  if (libraryId.isEmpty) {
    yield null;
    return;
  }

  final studentAsync = ref.watch(currentStudentProvider);
  final student = studentAsync.value;
  final curUser = FirebaseAuth.instance.currentUser;
  final curUid = curUser?.uid ?? '';
  final curEmail = curUser?.email?.toLowerCase().trim() ?? '';
  final studentId = student?.id ?? '';
  final studentUserId = student?.userId ?? '';
  final studentEmail = student?.email.toLowerCase().trim() ?? '';
  final studentPhone = student?.phone.replaceAll(RegExp(r'\D'), '') ?? '';

  final effectiveUserId = curUid.isNotEmpty
      ? curUid
      : (studentUserId.isNotEmpty ? studentUserId : studentId);

  if (effectiveUserId.isEmpty) {
    yield null;
    return;
  }

  try {
    // SEC-5 Guard: Firestore security rules enforce (resource.data.userId == uid).
    // Filtering by userId ensures the query matches the security rule without permission-denied.
    final queryStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('requests')
        .where('userId', isEqualTo: effectiveUserId)
        .where('type', isEqualTo: 'seat_change')
        .snapshots()
        .handleError((_) {});

    await for (final snap in queryStream) {
      final docs = snap.docs.where((d) {
        final data = d.data();
        final status = (data['status'] ?? 'pending').toString().toLowerCase();
        if (status != 'pending') return false;

        final sId = (data['studentId'] ?? '').toString();
        final sUid = (data['studentUserId'] ?? data['userId'] ?? '').toString();
        final sEmail = (data['studentEmail'] ?? '').toString().toLowerCase().trim();
        final sPhone = (data['studentPhone'] ?? '').toString().replaceAll(RegExp(r'\D'), '');

        if (studentId.isNotEmpty && sId == studentId) return true;
        if (curUid.isNotEmpty && (sUid == curUid || sId == curUid)) return true;
        if (studentUserId.isNotEmpty && (sUid == studentUserId || sId == studentUserId)) return true;
        if (curEmail.isNotEmpty && sEmail.isNotEmpty && curEmail == sEmail) return true;
        if (studentEmail.isNotEmpty && sEmail.isNotEmpty && studentEmail == sEmail) return true;
        if (studentPhone.isNotEmpty && sPhone.isNotEmpty &&
            (studentPhone == sPhone || studentPhone.endsWith(sPhone) || sPhone.endsWith(studentPhone))) {
          return true;
        }

        return false;
      }).toList();

      if (docs.isEmpty) {
        yield null;
      } else {
        docs.sort((a, b) {
          final tA = a.data()['createdAt'] as Timestamp?;
          final tB = b.data()['createdAt'] as Timestamp?;
          if (tA != null && tB != null) return tB.compareTo(tA);
          return 0;
        });
        final d = docs.first;
        yield {'id': d.id, ...d.data()};
      }
    }
  } catch (e) {
    debugPrint('studentPendingSeatChangeProvider stream error: $e');
    yield null;
  }
});

/// Real-time stream of the current student's pending plan renewal request.
/// Returns the renewal request doc if status is 'pending' or 'desk_payment_pending', null otherwise.
final studentPendingRenewalProvider = StreamProvider<Map<String, dynamic>?>((ref) async* {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  if (libraryId.isEmpty) {
    yield null;
    return;
  }

  final studentAsync = ref.watch(currentStudentProvider);
  final student = studentAsync.value;
  final curUser = FirebaseAuth.instance.currentUser;
  final curUid = curUser?.uid ?? '';
  final curEmail = curUser?.email?.toLowerCase().trim() ?? '';
  final studentId = student?.id ?? '';
  final studentUserId = student?.userId ?? '';
  final studentEmail = student?.email.toLowerCase().trim() ?? '';
  final studentPhone = student?.phone.replaceAll(RegExp(r'\D'), '') ?? '';

  final effectiveUserId = curUid.isNotEmpty
      ? curUid
      : (studentUserId.isNotEmpty ? studentUserId : studentId);

  if (effectiveUserId.isEmpty) {
    yield null;
    return;
  }

  try {
    // SEC-5 Guard: Firestore security rules enforce (resource.data.userId == uid).
    final queryStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('requests')
        .where('userId', isEqualTo: effectiveUserId)
        .where('type', isEqualTo: 'renewal')
        .snapshots()
        .handleError((_) {});

    await for (final snap in queryStream) {
      final docs = snap.docs.where((d) {
        final data = d.data();
        final status = (data['status'] ?? 'pending').toString().toLowerCase();
        if (status != 'pending' &&
            status != 'desk_payment_pending' &&
            status != 'payment_pending') {
          return false;
        }

        final sId = (data['studentId'] ?? '').toString();
        final sUid = (data['studentUserId'] ?? data['userId'] ?? '').toString();
        final sEmail = (data['studentEmail'] ?? '').toString().toLowerCase().trim();
        final sPhone = (data['studentPhone'] ?? '').toString().replaceAll(RegExp(r'\D'), '');

        if (studentId.isNotEmpty && sId == studentId) return true;
        if (curUid.isNotEmpty && (sUid == curUid || sId == curUid)) return true;
        if (studentUserId.isNotEmpty && (sUid == studentUserId || sId == studentUserId)) return true;
        if (curEmail.isNotEmpty && sEmail.isNotEmpty && curEmail == sEmail) return true;
        if (studentEmail.isNotEmpty && sEmail.isNotEmpty && studentEmail == sEmail) return true;
        if (studentPhone.isNotEmpty && sPhone.isNotEmpty &&
            (studentPhone == sPhone || studentPhone.endsWith(sPhone) || sPhone.endsWith(studentPhone))) {
          return true;
        }

        return false;
      }).toList();

      if (docs.isEmpty) {
        yield null;
      } else {
        docs.sort((a, b) {
          final tA = a.data()['createdAt'] as Timestamp?;
          final tB = b.data()['createdAt'] as Timestamp?;
          if (tA != null && tB != null) return tB.compareTo(tA);
          return 0;
        });
        final d = docs.first;
        yield {'id': d.id, ...d.data()};
      }
    }
  } catch (e) {
    debugPrint('studentPendingRenewalProvider stream error: $e');
    yield null;
  }
});

/// Real-time stream of the current student's most recently rejected request (within the last 7 days).
/// Captures rejected renewals, seat changes, admissions, or profile updates.
final studentRecentRejectedRequestProvider = StreamProvider<Map<String, dynamic>?>((ref) async* {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  if (libraryId.isEmpty) {
    yield null;
    return;
  }

  final studentAsync = ref.watch(currentStudentProvider);
  final student = studentAsync.value;
  final curUser = FirebaseAuth.instance.currentUser;
  final curUid = curUser?.uid ?? '';
  final curEmail = curUser?.email?.toLowerCase().trim() ?? '';
  final studentId = student?.id ?? '';
  final studentUserId = student?.userId ?? '';
  final studentEmail = student?.email.toLowerCase().trim() ?? '';
  final studentPhone = student?.phone.replaceAll(RegExp(r'\D'), '') ?? '';

  final effectiveUserId = curUid.isNotEmpty
      ? curUid
      : (studentUserId.isNotEmpty ? studentUserId : studentId);

  if (effectiveUserId.isEmpty && studentId.isEmpty) {
    yield null;
    return;
  }

  try {
    final queryStream = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('requests')
        .where('userId', isEqualTo: effectiveUserId)
        .snapshots()
        .handleError((_) {});

    final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7));

    await for (final snap in queryStream) {
      final docs = snap.docs.where((d) {
        final data = d.data();
        final status = (data['status'] ?? '').toString().toLowerCase();
        if (status != 'rejected') return false;

        final rejectedAt = (data['rejectedAt'] as Timestamp?)?.toDate();
        if (rejectedAt != null && rejectedAt.isBefore(sevenDaysAgo)) return false;

        final sId = (data['studentId'] ?? '').toString();
        final sUid = (data['studentUserId'] ?? data['userId'] ?? '').toString();
        final sEmail = (data['studentEmail'] ?? '').toString().toLowerCase().trim();
        final sPhone = (data['studentPhone'] ?? '').toString().replaceAll(RegExp(r'\D'), '');

        if (studentId.isNotEmpty && sId == studentId) return true;
        if (curUid.isNotEmpty && (sUid == curUid || sId == curUid)) return true;
        if (studentUserId.isNotEmpty && (sUid == studentUserId || sId == studentUserId)) return true;
        if (curEmail.isNotEmpty && sEmail.isNotEmpty && curEmail == sEmail) return true;
        if (studentEmail.isNotEmpty && sEmail.isNotEmpty && studentEmail == sEmail) return true;
        if (studentPhone.isNotEmpty && sPhone.isNotEmpty &&
            (studentPhone == sPhone || studentPhone.endsWith(sPhone) || sPhone.endsWith(studentPhone))) {
          return true;
        }

        return false;
      }).toList();

      if (docs.isEmpty) {
        yield null;
      } else {
        docs.sort((a, b) {
          final tA = a.data()['rejectedAt'] as Timestamp? ?? a.data()['createdAt'] as Timestamp?;
          final tB = b.data()['rejectedAt'] as Timestamp? ?? b.data()['createdAt'] as Timestamp?;
          if (tA != null && tB != null) return tB.compareTo(tA);
          return 0;
        });
        final d = docs.first;
        yield {'id': d.id, ...d.data()};
      }
    }
  } catch (e) {
    debugPrint('studentRecentRejectedRequestProvider stream error: $e');
    yield null;
  }
});

/// Legacy alias for backwards compatibility
final studentRecentRejectedRenewalProvider = studentRecentRejectedRequestProvider;

const _pageSize = 20;

final studentPageProvider = StateNotifierProvider.autoDispose<StudentPageNotifier, StudentPageState>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
  return StudentPageNotifier(libraryId);
});

class StudentPageState {
  final List<StudentModel> students;
  final bool isLoading;
  final bool hasMore;
  final String? error;
  final DocumentSnapshot? lastDoc;
  
  const StudentPageState({
    this.students = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.error,
    this.lastDoc,
  });
  
  StudentPageState copyWith({
    List<StudentModel>? students,
    bool? isLoading,
    bool? hasMore,
    String? error,
    DocumentSnapshot? lastDoc,
  }) => StudentPageState(
    students: students ?? this.students,
    isLoading: isLoading ?? this.isLoading,
    hasMore: hasMore ?? this.hasMore,
    error: error,
    lastDoc: lastDoc ?? this.lastDoc,
  );
}

class StudentPageNotifier extends StateNotifier<StudentPageState> {
  final String libraryId;
  
  StudentPageNotifier(this.libraryId) : super(const StudentPageState()) {
    loadFirst();
  }

  StudentModel _safeParseDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final rawGovId = data['govIdNumber']?.toString() ?? '';
    final decryptedGovId = EncryptionService.safeDecryptGovId(rawGovId, libraryId);
    return StudentModel.fromJson({
      ...data,
      'id': doc.id,
      'govIdNumber': decryptedGovId,
    });
  }
  
  Future<void> loadFirst() async {
    if (libraryId.isEmpty) return;
    state = state.copyWith(isLoading: true, students: [], lastDoc: null, hasMore: true);
    try {
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await FirebaseFirestore.instance
            .collection('libraries').doc(libraryId)
            .collection('students')
            .orderBy('createdAt', descending: true)
            .limit(_pageSize)
            .get();
      } catch (_) {
        snap = await FirebaseFirestore.instance
            .collection('libraries').doc(libraryId)
            .collection('students')
            .limit(_pageSize)
            .get();
      }

      final students = <StudentModel>[];
      for (final doc in snap.docs) {
        try {
          students.add(_safeParseDoc(doc));
        } catch (parseErr) {
          if (kDebugMode) debugPrint('Error parsing student doc ${doc.id}: $parseErr');
        }
      }

      state = state.copyWith(
        students: students,
        isLoading: false,
        hasMore: snap.docs.length == _pageSize,
        lastDoc: snap.docs.isNotEmpty ? snap.docs.last : null,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
  
  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore || state.lastDoc == null || libraryId.isEmpty) return;
    state = state.copyWith(isLoading: true);
    try {
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await FirebaseFirestore.instance
            .collection('libraries').doc(libraryId)
            .collection('students')
            .orderBy('createdAt', descending: true)
            .startAfterDocument(state.lastDoc!)
            .limit(_pageSize)
            .get();
      } catch (_) {
        snap = await FirebaseFirestore.instance
            .collection('libraries').doc(libraryId)
            .collection('students')
            .startAfterDocument(state.lastDoc!)
            .limit(_pageSize)
            .get();
      }

      final newStudents = <StudentModel>[];
      for (final doc in snap.docs) {
        try {
          newStudents.add(_safeParseDoc(doc));
        } catch (parseErr) {
          if (kDebugMode) debugPrint('Error parsing student doc ${doc.id}: $parseErr');
        }
      }

      state = state.copyWith(
        students: [...state.students, ...newStudents],
        isLoading: false,
        hasMore: snap.docs.length == _pageSize,
        lastDoc: snap.docs.isNotEmpty ? snap.docs.last : null,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
  
  void refresh() => loadFirst();
}

/// Persistent UI view state for StudentListScreen so filter, search, sort,
/// scroll offset, and selected student survive navigation, tab switches, or rebuilds.
class StudentListViewState {
  final String selectedFilter;
  final String searchQuery;
  final String? sortOrderName;
  final double scrollOffset;
  final String? selectedStudentId;

  const StudentListViewState({
    this.selectedFilter = 'All',
    this.searchQuery = '',
    this.sortOrderName,
    this.scrollOffset = 0.0,
    this.selectedStudentId,
  });

  StudentListViewState copyWith({
    String? selectedFilter,
    String? searchQuery,
    String? sortOrderName,
    double? scrollOffset,
    String? selectedStudentId,
    bool clearSelectedStudentId = false,
  }) {
    return StudentListViewState(
      selectedFilter: selectedFilter ?? this.selectedFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      sortOrderName: sortOrderName ?? this.sortOrderName,
      scrollOffset: scrollOffset ?? this.scrollOffset,
      selectedStudentId: clearSelectedStudentId ? null : (selectedStudentId ?? this.selectedStudentId),
    );
  }
}

final studentListViewStateProvider = StateProvider<StudentListViewState>((ref) {
  return const StudentListViewState();
});

