import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/services/branch_management_service.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';

/// Idempotently seeds or resets a realistic `DEMO01` library (`libraries/demo_library`)
/// for full-feature sales demonstrations without exposing real Cozy Corner student data.
class DemoLibrarySeeder {
  DemoLibrarySeeder._();

  static const String demoLibraryId = 'demo_library';
  static const String demoJoinCode = 'DEMO01';
  static const int currentSeedVersion = 2;

  static String formatDateKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';

  static Future<void> seedOrResetDemoLibrary({
    required String ownerUid,
    String ownerEmail = 'ksonpethkar@gmail.com',
    bool resetIfExists = false,
  }) async {
    final db = FirebaseFirestore.instance;
    final libRef = db.collection('libraries').doc(demoLibraryId);
    final now = DateTime.now();
    final todayKey = formatDateKey(now);

    if (!resetIfExists) {
      try {
        final libSnap = await libRef.get();
        if (libSnap.exists) {
          final data = libSnap.data() ?? const <String, dynamic>{};
          final lastSeededDate = data['lastSeededDate']?.toString() ?? '';
          final seedVersion = (data['seedVersion'] as num?)?.toInt() ?? 0;

          if (lastSeededDate == todayKey && seedVersion >= currentSeedVersion) {
            final secCheck = await libRef.collection('sections').limit(1).get();
            final planCheck = await libRef.collection('plans').limit(1).get();
            if (secCheck.docs.isNotEmpty && planCheck.docs.isNotEmpty) {
              // Same calendar day & current seed version: preserve visitor changes
              return;
            }
          }
        }
      } catch (_) {}
    }

    final batch = db.batch();

    batch.set(libRef, {
      'id': demoLibraryId,
      'name': 'StudyHub Demo Study Centre',
      'slug': 'demo_library',
      'joinCode': demoJoinCode,
      'address': 'MG Road, Demo Campus, Pune - 411001',
      'phone': '+91 98765 43210',
      'contact': '+91 98765 43210',
      'helplineNumber': '+91 98765 43210',
      'email': ownerEmail,
      'ownerName': 'Krishna Sonpethkar',
      'ownerEmail': 'ksonpethkar@gmail.com',
      'ownerId': 'demo_sandbox_owner',
      'isDemoSandbox': true,
      'lastSeededDate': todayKey,
      'seedVersion': currentSeedVersion,
      if (resetIfExists) 'logoUrl': '',
      'tagline': 'Interactive Full-Feature SaaS Demo',
      'operatingHours': '6:00 AM - 11:00 PM',
      'accentColor': 0xFF2563EB,
      'saasPlan': 'founder',
      'subscriptionStatus': 'active',
      'facilities': AmenityCatalog.safeDefaultLabels,
      'amenities': AmenityCatalog.toStructuredAmenities(AmenityCatalog.safeDefaultLabels),
      'upiId': 'demo@upi',
      'templateLanguage': 'mr',
      'createdAt': now.toIso8601String(),
      'updatedAt': now.toIso8601String(),
    }, SetOptions(merge: true));

    // 3 Demo Plans
    final plans = [
      {'id': 'demo_plan_1m', 'name': 'Monthly Plan', 'duration': 1, 'durationUnit': 'months', 'price': 1000.0, 'originalPrice': 1200.0, 'displayOrder': 1},
      {'id': 'demo_plan_3m', 'name': 'Quarterly Saver', 'duration': 3, 'durationUnit': 'months', 'price': 2700.0, 'originalPrice': 3600.0, 'displayOrder': 2, 'isFeatured': true},
      {'id': 'demo_plan_6m', 'name': 'Half-Yearly Plan', 'duration': 6, 'durationUnit': 'months', 'price': 5100.0, 'originalPrice': 7200.0, 'displayOrder': 3},
    ];
    for (final p in plans) {
      batch.set(libRef.collection('plans').doc(p['id'] as String), {
        ...p,
        'libraryId': demoLibraryId,
        'isActive': true,
        'gracePeriodDays': 3,
        'createdAt': now.toIso8601String(),
      }, SetOptions(merge: true));
    }

    // 2 Sections = 40 Desks (30 Hall A + 10 AC Cabin)
    batch.set(libRef.collection('sections').doc('demo_hall_a'), {
      'id': 'demo_hall_a',
      'libraryId': demoLibraryId,
      'name': 'Main Reading Hall A',
      'rows': 5,
      'cols': 6,
      'totalSeats': 30,
      'color': 0xFF2563EB,
      'priceModifier': 0.0,
      'createdAt': now.toIso8601String(),
    }, SetOptions(merge: true));

    batch.set(libRef.collection('sections').doc('demo_ac_cabin'), {
      'id': 'demo_ac_cabin',
      'libraryId': demoLibraryId,
      'name': 'AC Silent Cabin',
      'rows': 2,
      'cols': 5,
      'totalSeats': 10,
      'color': 0xFF059669,
      'priceModifier': 300.0,
      'createdAt': now.toIso8601String(),
    }, SetOptions(merge: true));

    // 10 Sample Students (active, expiring soon, grace, birthday today)
    final sampleNames = [
      'Aarav Deshmukh',
      'Priya Kulkarni',
      'Rohan Patil',
      'Sneha Joshi',
      'Aditya Shinde',
      'Neha Pawar',
      'Vikram Jadhav',
      'Pooja Chavan',
      'Omkar More',
      'Kaveri Bhosale',
    ];

    for (int i = 0; i < 30; i++) {
      final seatNo = i + 1;
      final seatId = 'demo_seat_$seatNo';
      // Desks 1-9 occupied by students 1-9; student 10 (expired) has no desk so counts match 100%
      final isOccupied = i < 9;
      final stuId = isOccupied ? 'demo_stu_${i + 1}' : null;
      final stuName = isOccupied ? sampleNames[i] : null;
      batch.set(libRef.collection('sections').doc('demo_hall_a').collection('seats').doc(seatId), {
        'id': seatId,
        'libraryId': demoLibraryId,
        'sectionId': 'demo_hall_a',
        'label': '$seatNo',
        'row': i ~/ 6,
        'col': i % 6,
        'status': isOccupied ? 'occupied' : 'available',
        'studentId': ?stuId,
        'studentName': ?stuName,
      }, SetOptions(merge: true));
    }

    for (int i = 0; i < 10; i++) {
      final seatNo = 31 + i;
      final seatId = 'demo_seat_$seatNo';
      batch.set(libRef.collection('sections').doc('demo_ac_cabin').collection('seats').doc(seatId), {
        'id': seatId,
        'libraryId': demoLibraryId,
        'sectionId': 'demo_ac_cabin',
        'label': 'AC-$seatNo',
        'row': i ~/ 5,
        'col': i % 5,
        'status': 'available',
      }, SetOptions(merge: true));
    }

    const activeOffsets = [3, 5, 18, 22, 25, 28, 30];
    for (int i = 0; i < sampleNames.length; i++) {
      final stuId = 'demo_stu_${i + 1}';
      final seatNo = i + 1;
      final endOffsetDays = i < activeOffsets.length
          ? activeOffsets[i]
          : (i == 7 ? 2 : (i == 8 ? -1 : -5));
      final status = endOffsetDays >= 0 ? 'active' : (endOffsetDays >= -3 ? 'grace' : 'expired');
      final dob = i == 0
          ? DateTime(2002, now.month, now.day) // Birthday today for live demo!
          : DateTime(2001, ((i * 2) % 12) + 1, 15);

      final hasDesk = i < 9;
      batch.set(libRef.collection('students').doc(stuId), {
        'id': stuId,
        'libraryId': demoLibraryId,
        'name': sampleNames[i],
        'phone': '900000000$i',
        'email': 'demo.student${i + 1}@example.com',
        'membershipNumber': 'DEMO-${100 + i + 1}',
        'seatId': hasDesk ? 'demo_seat_$seatNo' : FieldValue.delete(),
        'seatLabel': hasDesk ? '$seatNo' : FieldValue.delete(),
        'sectionId': hasDesk ? 'demo_hall_a' : FieldValue.delete(),
        'sectionName': hasDesk ? 'Main Reading Hall A' : FieldValue.delete(),
        'planId': 'demo_plan_1m',
        'planName': 'Monthly Plan',
        'membershipStatus': status,
        'planStartDate': now.subtract(const Duration(days: 8)).toIso8601String(),
        'planEndDate': now.add(Duration(days: endOffsetDays)).toIso8601String(),
        'dob': dob.toIso8601String(),
        'pendingDueBalance': i == 2 ? 300.0 : 0.0,
        'createdAt': now.subtract(const Duration(days: 8)).toIso8601String(),
      }, SetOptions(merge: true));

      // Seed matching payment record so Finance, Ledger & Receipts reflect live data
      batch.set(libRef.collection('payments').doc('demo_pay_${i + 1}'), {
        'id': 'demo_pay_${i + 1}',
        'libraryId': demoLibraryId,
        'studentId': stuId,
        'studentName': sampleNames[i],
        'planId': 'demo_plan_1m',
        'planName': 'Monthly Plan',
        'amount': i == 2 ? 700.0 : 1000.0,
        'paymentMethod': i.isEven ? 'UPI' : 'Cash',
        'status': 'completed',
        'receiptNumber': 'DEMO-REC-${100 + i + 1}',
        'paymentDate': now.subtract(const Duration(days: 8)).toIso8601String(),
        'createdAt': now.subtract(const Duration(days: 8)).toIso8601String(),
      }, SetOptions(merge: true));
    }

    // Seed sample Announcement & Expense for rich Finance/Notice Board demo
    batch.set(libRef.collection('announcements').doc('demo_ann_1'), {
      'id': 'demo_ann_1',
      'libraryId': demoLibraryId,
      'title': 'Welcome to StudyHub Demo Study Centre',
      'message': 'Silent study hours are observed across Hall A and AC Cabin. High-speed Wi-Fi details are on your Student Home pass.',
      'type': 'notice',
      'priority': 'general',
      'targetAudience': 'all',
      'isActive': true,
      'createdAt': now.subtract(const Duration(days: 2)).toIso8601String(),
    }, SetOptions(merge: true));

    batch.set(libRef.collection('expenses').doc('demo_exp_1'), {
      'id': 'demo_exp_1',
      'libraryId': demoLibraryId,
      'title': 'High-Speed Fiber Broadband',
      'category': 'Internet & Wi-Fi',
      'amount': 1499.0,
      'date': now.subtract(const Duration(days: 4)).toIso8601String(),
      'createdAt': now.subtract(const Duration(days: 4)).toIso8601String(),
    }, SetOptions(merge: true));

    await batch.commit();
  }

  /// Permanently removes the `DEMO01` sandbox library (`libraries/demo_library`)
  /// and all its subcollections so it no longer appears in the Branch switcher.
  static Future<void> removeDemoLibrary() async {
    await BranchManagementService.deleteLibraryCompletely(
      demoLibraryId,
      allowDefault: true,
    );
  }
}
