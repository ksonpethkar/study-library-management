import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/dashboard/presentation/screens/revenue_dashboard_screen.dart';
import 'package:study_library/features/expenses/presentation/screens/expense_list_screen.dart';
import 'package:study_library/features/settings/presentation/screens/data_export_screen.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/l10n/app_localizations.dart';

/// Unified 3-tab Financial Hub combining Revenue & Profit, Operating Expenses, and CSV/GST Reports.
class FinanceHubScreen extends ConsumerStatefulWidget {
  final int initialTab;
  const FinanceHubScreen({super.key, this.initialTab = 0});

  @override
  ConsumerState<FinanceHubScreen> createState() => _FinanceHubScreenState();
}

class _FinanceHubScreenState extends ConsumerState<FinanceHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 2),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canViewRev = ref.watch(canViewRevenueProvider);
    final canExport = ref.watch(canExportDataProvider);
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminHome);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: l10n?.backTooltip ?? 'Back',
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(Routes.adminHome),
          ),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(l10n?.financeHubTitle ?? 'Finance, Expenses & Reports'),
          ),
          bottom: TabBar(
            controller: _tabController,
            isScrollable: false,
            tabs: [
              Tab(icon: const Icon(Icons.trending_up_rounded, size: 18), text: l10n?.revenueTab ?? 'Revenue'),
              Tab(icon: const Icon(Icons.receipt_long_rounded, size: 18), text: l10n?.expensesTab ?? 'Expenses'),
              Tab(icon: const Icon(Icons.file_download_outlined, size: 18), text: l10n?.reportsTab ?? 'Reports'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            const RevenueDashboardScreen(isEmbedded: true),
            canViewRev
                ? const ExpenseListScreen(isEmbedded: true)
                : Center(
                    child: Text(l10n?.noExpensePermission ?? 'You do not have permission to view expenses.'),
                  ),
            canExport
                ? const DataExportScreen(isEmbedded: true)
                : Center(
                    child: Text(l10n?.noExportPermission ?? 'You do not have permission to export reports.'),
                  ),
          ],
        ),
      ),
    );
  }
}
