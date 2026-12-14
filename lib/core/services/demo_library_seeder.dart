import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';

/// Idempotently seeds or resets a realistic `DEMO01` library (`libraries/demo_library`)
/// for full-feature sales demonstrations without exposing real Cozy Corner student data.
class DemoLibrarySeeder {
  DemoLibrarySeeder._();

  static const String demoLibraryId = 'demo_library';
  static const String demoJoinCode = 'DEMO01';

  static Future<void> seedOrResetDemoLibrary({
    required String ownerUid,
    String ownerEmail = 'thecozycornersc@gmail.com',
  }) async {
    final db = FirebaseFirestore.instance;
    final libRef = db.collection('libraries').doc(demoLibraryId);
    final now = DateTime.now();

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
      'ownerId': 'demo_sandbox_owner',
      'isDemoSandbox': true,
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
      final isOccupied = i < sampleNames.length;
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

    for (int i = 0; i < sampleNames.length; i++) {
      final stuId = 'demo_stu_${i + 1}';
      final seatNo = i + 1;
      final endOffsetDays = i == 7 ? 2 : (i == 8 ? -1 : (i == 9 ? -5 : 22));
      final status = endOffsetDays >= 0 ? 'active' : (endOffsetDays >= -3 ? 'grace' : 'expired');
      final dob = i == 0
          ? DateTime(2002, now.month, now.day) // Birthday today for live demo!
          : DateTime(2001, ((i * 2) % 12) + 1, 15);

      batch.set(libRef.collection('students').doc(stuId), {
        'id': stuId,
        'libraryId': demoLibraryId,
        'name': sampleNames[i],
        'phone': '900000000$i',
        'email': 'demo.student${i + 1}@example.com',
        'membershipNumber': 'DEMO-${100 + i + 1}',
        'seatId': 'demo_seat_$seatNo',
        'seatLabel': '$seatNo',
        'sectionId': 'demo_hall_a',
        'sectionName': 'Main Reading Hall A',
        'planId': 'demo_plan_1m',
        'planName': 'Monthly Plan',
        'membershipStatus': status,
        'planStartDate': now.subtract(const Duration(days: 8)).toIso8601String(),
        'planEndDate': now.add(Duration(days: endOffsetDays)).toIso8601String(),
        'dob': dob.toIso8601String(),
        'pendingDueBalance': i == 2 ? 300.0 : 0.0,
        'createdAt': now.subtract(const Duration(days: 8)).toIso8601String(),
      }, SetOptions(merge: true));
    }

    await batch.commit();
  }

  /// Permanently removes the `DEMO01` sandbox library (`libraries/demo_library`)
  /// and all its subcollections so it no longer appears in the Branch switcher.
  static Future<void> removeDemoLibrary() async {
    final db = FirebaseFirestore.instance;
    final libRef = db.collection('libraries').doc(demoLibraryId);

    final List<DocumentReference> refsToDelete = [];

    // 1. Collect nested seats inside every section
    try {
      final sectionsSnap = await libRef.collection('sections').get();
      for (final secDoc in sectionsSnap.docs) {
        final seatsSnap = await secDoc.reference.collection('seats').get();
        for (final seatDoc in seatsSnap.docs) {
          refsToDelete.add(seatDoc.reference);
        }
        refsToDelete.add(secDoc.reference);
      }
    } catch (_) {}

    // 2. Collect top-level demo subcollections
    for (final colName in const [
      'plans',
      'students',
      'payments',
      'requests',
      'expenses',
      'announcements',
      'holidays',
      'staff',
      'waiting_list',
    ]) {
      try {
        final snap = await libRef.collection(colName).get();
        for (final doc in snap.docs) {
          refsToDelete.add(doc.reference);
        }
      } catch (_) {}
    }

    // 3. Delete all collected docs in safe chunks (< 500 ops per batch)
    const chunkSize = 400;
    for (int i = 0; i < refsToDelete.length; i += chunkSize) {
      final end = (i + chunkSize < refsToDelete.length) ? i + chunkSize : refsToDelete.length;
      final b = db.batch();
      for (final r in refsToDelete.sublist(i, end)) {
        b.delete(r);
      }
      await b.commit();
    }

    // 4. Delete the demo_library document itself
    await libRef.delete();
  }
}
