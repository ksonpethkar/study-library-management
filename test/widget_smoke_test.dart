import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_library/core/widgets/animated_action_icon.dart';
import 'package:study_library/core/widgets/brand_logo_widget.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/core/widgets/export_share_sheet.dart';
import 'package:study_library/core/widgets/staggered_list_item.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));

  testWidgets('BrandLogoWidget renders neutral local_library_rounded icon for demo/fresh tenants', (tester) async {
    await tester.pumpWidget(wrap(const BrandLogoWidget(isNeutralTenant: true, size: 56)));
    expect(find.byIcon(Icons.local_library_rounded), findsOneWidget);
  });

  testWidgets('AnimatedActionIcon morphs to done icon on tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      wrap(
        AnimatedActionIcon(
          icon: Icons.copy_rounded,
          onPressed: () => tapped = true,
        ),
      ),
    );

    expect(find.byIcon(Icons.copy_rounded), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();

    expect(tapped, isTrue);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    // Let reset timer fire before test teardown
    await tester.pump(const Duration(milliseconds: 1600));
  });

  testWidgets('CozyPressable triggers onTap cleanly without Opacity saveLayer', (tester) async {
    var count = 0;
    await tester.pumpWidget(
      wrap(
        CozyPressable(
          onTap: () => count++,
          child: const Text('Tap Me'),
        ),
      ),
    );

    expect(find.byType(Opacity), findsNothing);
    expect(find.byType(FadeTransition), findsWidgets);
    await tester.tap(find.text('Tap Me'));
    await tester.pumpAndSettle();
    expect(count, 1);
  });

  testWidgets('StaggeredListItem renders child without throwing', (tester) async {
    await tester.pumpWidget(
      wrap(const StaggeredListItem(index: 2, child: Text('Card Item'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('Card Item'), findsOneWidget);
  });

  testWidgets('ExportShareSheet displays report title, filename, and action buttons', (tester) async {
    await tester.pumpWidget(
      wrap(
        ExportShareSheet(
          fileName: 'expenses_ledger.csv',
          reportTitle: 'Expenses Ledger',
          summaryText: 'CR: ₹50,000 | DR: ₹12,000 | Net: ₹38,000',
          onOpen: () {},
        ),
      ),
    );

    expect(find.text('Expenses Ledger Ready'), findsOneWidget);
    expect(find.text('expenses_ledger.csv'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
  });
}
