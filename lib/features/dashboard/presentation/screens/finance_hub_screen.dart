import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/dashboard/presentation/screens/revenue_dashboard_screen.dart';
import 'package:study_library/features/expenses/presentation/screens/expense_list_screen.dart';
import 'package:study_library/features/settings/presentation/screens/data_export_screen.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';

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
            tooltip: 'Back',
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(Routes.adminHome),
          ),
          title: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('Finance, Expenses & Reports'),
          ),
          bottom: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: const [
              Tab(icon: Icon(Icons.trending_up_rounded, size: 18), text: 'Revenue & Profit'),
              Tab(icon: Icon(Icons.receipt_long_rounded, size: 18), text: 'Expenses Ledger'),
              Tab(icon: Icon(Icons.file_download_outlined, size: 18), text: 'Reports & Export'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            const RevenueDashboardScreen(isEmbedded: true),
            canViewRev
                ? const ExpenseListScreen(isEmbedded: true)
                : const Center(
                    child: Text('You do not have permission to view expenses.'),
                  ),
            canExport
                ? const DataExportScreen(isEmbedded: true)
                : const Center(
                    child: Text('You do not have permission to export reports.'),
                  ),
          ],
        ),
      ),
    );
  }
}
