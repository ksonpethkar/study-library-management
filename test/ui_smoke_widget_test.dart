import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_library/core/theme/app_theme.dart';
import 'package:study_library/core/widgets/facility_tour_sheet.dart';
import 'package:study_library/core/widgets/not_found_screen.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:study_library/features/qr_share/presentation/widgets/entrance_poster_card.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/services/poster_config_service.dart';

void main() {
  testWidgets('EntrancePosterCard renders cleanly at 360px mobile width with PosterLayoutConfig', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    final lib = LibraryModel(
      id: 'lib_ui_test',
      name: 'The Cozy Corner Study Centre',
      address: 'Nath Road, Parli-431515',
      logoUrl: '',
      contact: '9403243830',
      ownerId: 'owner_1',
      accentColor: 0xFF5D4037,
      welcomeMessage: 'Welcome To The Cozy Corner Study Centre',
      operatingHours: '6:00 AM - 11:00 PM',
      socialLinks: const {},
      rulesText: 'Maintain silence',
      helplineNumber: '9403243830',
      adminPhotoUrl: '',
      waitingListMode: WaitingListMode.waitingList,
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 1),
    );

    final amenities = [
      {'id': 'wifi', 'label': 'High-Speed Wi-Fi', 'enabled': true},
      {'id': 'power', 'label': 'Power Sockets', 'enabled': true},
      {'id': 'ro_water', 'label': 'Purified RO Water', 'enabled': true},
      {'id': 'cctv', 'label': '24x7 CCTV', 'enabled': true},
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          occupancyProvider.overrideWith((ref) => Stream.value({'available': 12, 'total': 60})),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Center(
              child: FittedBox(
                fit: BoxFit.contain,
                child: EntrancePosterCard(
                  library: lib,
                  libraryId: 'lib_ui_test',
                  amenities: amenities,
                  config: const PosterLayoutConfig(
                    showLiveSeatCount: true,
                    showHowToSteps: true,
                    qrSizeMode: 'large',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('THE COZY CORNER STUDY CENTRE'), findsOneWidget);
    expect(find.text('Smart Study Center & Silent Reading Hall'), findsOneWidget);
    expect(find.text('12 of 60 Desks Open Live'), findsNothing);
    expect(find.text('NO APP REQUIRED • INSTANT LIVE SEAT MAP'), findsOneWidget);
    expect(find.text('Scan QR Code'), findsOneWidget);
    expect(find.text('Pick Vacant Desk'), findsOneWidget);
    expect(find.text('Apply Online'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('FacilityTourSheet renders at 360px in Charcoal dark theme with 1-tap Get Started', (tester) async {
    tester.view.physicalSize = const Size(360, 760);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    final charcoalDark = AppTheme.fromSeed(
      const Color(0xFF18181B),
      brightness: Brightness.dark,
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: charcoalDark,
          home: const Scaffold(
            body: FacilityTourSheet(),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Dedicated Reserved Desk'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('NotFoundScreen renders cleanly at 360px in Charcoal dark theme', (tester) async {
    tester.view.physicalSize = const Size(360, 760);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    final charcoalDark = AppTheme.fromSeed(
      const Color(0xFF18181B),
      brightness: Brightness.dark,
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: charcoalDark,
          home: const NotFoundScreen(uri: null, error: null),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('404 • Page Not Found'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final localeCode in ['en', 'hi', 'mr']) {
    testWidgets('QuickControlCenterSheet renders cleanly in "$localeCode" at 360px with 1.3x text scale', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentUserStaffProvider.overrideWithValue(const AsyncValue.data(null)),
          ],
          child: MaterialApp(
            locale: Locale(localeCode),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
              child: const Scaffold(
                body: QuickControlCenterSheet(
                  libraryId: 'lib_ui_test',
                  isStudent: false,
                  pendingRequestsCount: 2,
                  renewalsDueCount: 1,
                ),
              ),
            ),
          ),
        ),
      );

      // Cozy3DIconBadge uses floatIdle: true (infinite animation), so pump fixed frames.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      expect(tester.takeException(), isNull);
    });
  }
}
