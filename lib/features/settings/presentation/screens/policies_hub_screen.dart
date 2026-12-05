import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/settings/presentation/screens/grace_period_screen.dart';
import 'package:study_library/features/settings/presentation/screens/rules_editor_screen.dart';

/// Unified 2-tab Library Policies & Rules Hub combining Grace Period & Conduct Rules.
class PoliciesHubScreen extends StatefulWidget {
  final int initialTab;
  const PoliciesHubScreen({super.key, this.initialTab = 0});

  @override
  State<PoliciesHubScreen> createState() => _PoliciesHubScreenState();
}

class _PoliciesHubScreenState extends State<PoliciesHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 1),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminMore);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(Routes.adminMore),
          ),
          title: const Text('Library Policies & Rules'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(
                icon: Icon(Icons.hourglass_top_rounded, size: 18),
                text: 'Grace Period',
              ),
              Tab(
                icon: Icon(Icons.gavel_rounded, size: 18),
                text: 'Conduct Rules',
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            GracePeriodScreen(isEmbedded: true),
            RulesEditorScreen(isEmbedded: true),
          ],
        ),
      ),
    );
  }
}
