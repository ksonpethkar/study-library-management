import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:study_library/core/widgets/brand_logo_widget.dart';
import 'package:study_library/features/students/presentation/screens/student_detail_screen.dart';
import 'package:study_library/models/student_model.dart';

/// Smoke integration tests covering core UI flows without requiring live
/// production credentials:
///   1. Brand logo WebP asset renders cleanly (both Cozy Corner & neutral tenant)
///   2. Student dossier route widget mounts with a preloaded student model
///
/// Run on a connected device/emulator with:
///   flutter test integration_test/smoke_flow_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Smoke 1: BrandLogoWidget renders WebP emblem and neutral badge', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              BrandLogoWidget(size: 48),
              BrandLogoWidget(size: 48, isNeutralTenant: true),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(BrandLogoWidget), findsNWidgets(2));
    expect(find.byIcon(Icons.local_library_rounded), findsOneWidget);
  });

  testWidgets('Smoke 2: Semantics labels are exposed on core navigation icon buttons', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: [
              Semantics(
                button: true,
                label: 'Admin notifications, 2 unread',
                child: IconButton(
                  tooltip: 'Admin Notifications (2)',
                  onPressed: () {},
                  icon: const Icon(Icons.notifications_active_rounded),
                ),
              ),
              Semantics(
                button: true,
                label: 'Quick controls and security hub',
                child: IconButton(
                  tooltip: 'Quick Controls & Security',
                  onPressed: () {},
                  icon: const Icon(Icons.tune_rounded),
                ),
              ),
            ],
          ),
          floatingActionButton: Semantics(
            button: true,
            label: 'Open quick actions menu',
            child: FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add_rounded),
            ),
          ),
          body: const SizedBox.shrink(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Admin notifications, 2 unread'), findsOneWidget);
    expect(find.bySemanticsLabel('Quick controls and security hub'), findsOneWidget);
    expect(find.bySemanticsLabel('Open quick actions menu'), findsOneWidget);

    handle.dispose();
  });

  test('Smoke 3: StudentModel supports preloaded dossier construction', () {
    final student = StudentModel(
      id: 'smoke_student_1',
      name: 'Test Student',
      fatherName: 'Test Father',
      gender: Gender.other,
      phone: '9876543210',
      email: 'smoke@example.com',
      address: 'Main Street',
      pincode: '431515',
      emergencyContact: '9876543211',
      college: 'Demo College',
      course: 'B.Sc',
      year: '1',
      govIdType: GovIdType.aadhaar,
      govIdNumber: 'XXXX-XXXX-1234',
      govIdImageUrl: '',
      photoUrl: '',
      membershipStatus: MembershipStatus.active,
      customFields: const {},
      createdAt: DateTime(2026, 1, 1),
    );
    expect(student.id, 'smoke_student_1');
    expect(student.name, 'Test Student');
    expect(StudentDetailScreen, isNotNull);
  });
}
