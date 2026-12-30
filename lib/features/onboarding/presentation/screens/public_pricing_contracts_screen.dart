import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/models/sales_catalog_models.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/services/sales_catalog_service.dart';
import 'package:study_library/core/utils/external_link_helper.dart';

/// Public zero-auth Pricing, Custom Pack Estimator, Instant Dynamic Contract &
/// Owner Contact showcase for StudyHub (`studyhub-demo-2026.web.app/app/plans`).
class PublicPricingContractsScreen extends ConsumerStatefulWidget {
  const PublicPricingContractsScreen({super.key});

  @override
  ConsumerState<PublicPricingContractsScreen> createState() =>
      _PublicPricingContractsScreenState();
}

class _PublicPricingContractsScreenState
    extends ConsumerState<PublicPricingContractsScreen> {
  BillingTerm _selectedTerm = BillingTerm.yearly;
  BillingTerm _customTerm = BillingTerm.yearly;
  String _selectedTier = 'all';
  int _customSeats = 120;
  int _customBranches = 1;
  final Set<String> _selectedModules = {'enableQrScan', 'enableRevenueDashboard'};

  String _extractTierLabel(DynamicSaasPlan plan) {
    final name = plan.name.trim();
    if (name.contains('—')) {
      return name.split('—').first.trim();
    }
    if (name.contains('-')) {
      return name.split('-').first.trim();
    }
    final first = name.split(' ').first.trim();
    return first.isEmpty ? 'Other' : first;
  }

  Future<void> _launchUri(String raw) async {
    await ExternalLinkHelper.openUrl(context, raw);
  }

  void _openContractFlow({
    required SalesCatalogConfig catalog,
    required ContractTemplatesConfig contracts,
    required String planId,
    required String planName,
    required BillingTerm term,
    required double totalPayable,
    required String seatLimit,
    required String studentLimit,
    required String branchLimit,
    required List<String> moduleTitles,
    List<String> highlights = const [],
    required String contractTemplateId,
  }) {
    final template = contracts.byIdOrTerm(contractTemplateId, term);
    final libCtrl = TextEditingController();
    final ownerCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final cityCtrl = TextEditingController();
    final contractId = 'LS-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final now = DateTime.now();
    final effDate = DateFormat('dd MMM yyyy').format(now);
    final expDate = term == BillingTerm.lifetimeBuyout
        ? 'Perpetual (Lifetime)'
        : DateFormat('dd MMM yyyy').format(
            DateTime(
              now.year,
              now.month +
                  (term == BillingTerm.quarterly
                      ? 3
                      : term == BillingTerm.halfYearly
                          ? 6
                          : 12),
              now.day,
            ),
          );
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    final totalStr = totalPayable <= 0 ? '₹0' : inr.format(totalPayable);
    bool submitting = false;
    String? inlineError;

    final isPhone = MediaQuery.sizeOf(context).width < 600;

    Widget buildBody(
      BuildContext ctx,
      StateSetter setDlg,
      String rendered,
      bool isCompact,
    ) {
      final libField = TextField(
        controller: libCtrl,
        onChanged: (_) => setDlg(() {}),
        decoration: const InputDecoration(
          labelText: 'Your Library Name *',
          isDense: true,
          border: OutlineInputBorder(),
        ),
      );
      final ownerField = TextField(
        controller: ownerCtrl,
        onChanged: (_) => setDlg(() {}),
        decoration: const InputDecoration(
          labelText: 'Your Full Name *',
          isDense: true,
          border: OutlineInputBorder(),
        ),
      );
      final phoneField = TextField(
        controller: phoneCtrl,
        keyboardType: TextInputType.phone,
        onChanged: (_) => setDlg(() {}),
        decoration: const InputDecoration(
          labelText: 'WhatsApp / Phone *',
          isDense: true,
          border: OutlineInputBorder(),
        ),
      );
      final cityField = TextField(
        controller: cityCtrl,
        onChanged: (_) => setDlg(() {}),
        decoration: const InputDecoration(
          labelText: 'City',
          isDense: true,
          border: OutlineInputBorder(),
        ),
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0F766E).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$planName • ${term.label} • $totalStr',
                  style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0F766E)),
                ),
                const SizedBox(height: 2),
                Text(contractId, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (isCompact) ...[
            libField,
            const SizedBox(height: 8),
            ownerField,
            const SizedBox(height: 8),
            phoneField,
            const SizedBox(height: 8),
            cityField,
          ] else ...[
            Row(
              children: [
                Expanded(child: libField),
                const SizedBox(width: 8),
                Expanded(child: ownerField),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: phoneField),
                const SizedBox(width: 8),
                Expanded(child: cityField),
              ],
            ),
          ],
          const SizedBox(height: 8),
          TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            onChanged: (_) => setDlg(() {}),
            decoration: const InputDecoration(
              labelText: 'Email (for PDF & workspace login)',
              isDense: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Live Contract Preview:', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            constraints: BoxConstraints(maxHeight: isCompact ? 200 : 240),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: SingleChildScrollView(
              child: SelectableText(
                rendered,
                style: const TextStyle(fontSize: 11.5, height: 1.45, color: Color(0xFF1E293B)),
              ),
            ),
          ),
          if (inlineError != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(inlineError!, style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ],
        ],
      );
    }

    Future<void> handleDownloadPdf(String rendered) async {
      final bytes = await SalesCatalogService.generateContractPdfBytes(
        contractId: contractId,
        title: template.name,
        subtitle: template.headerSubtitle,
        renderedBody: rendered,
        contact: catalog.salesContact,
        clientLibraryName: libCtrl.text.trim(),
        clientOwnerName: ownerCtrl.text.trim(),
        clientPhone: phoneCtrl.text.trim(),
        clientEmail: emailCtrl.text.trim(),
        clientCity: cityCtrl.text.trim(),
        planName: planName,
        billingTermLabel: '${term.label} (${term.durationLabel})',
        seatLimit: seatLimit,
        studentLimit: studentLimit,
        branchLimit: branchLimit,
        totalPayable: totalStr,
        effectiveDate: effDate,
        expiryDate: expDate,
        includedModules: moduleTitles,
        highlights: highlights,
      );
      await SalesCatalogService.shareOrDownloadContractPdf(
        bytes: bytes,
        contractId: contractId,
      );
    }

    Future<void> handleSubmit(BuildContext ctx, StateSetter setDlg) async {
      if (libCtrl.text.trim().isEmpty || phoneCtrl.text.trim().length < 10) {
        setDlg(() => inlineError = 'Please enter Library Name and 10-digit WhatsApp number.');
        return;
      }
      setDlg(() {
        submitting = true;
        inlineError = null;
      });
      try {
        await SalesCatalogService.submitLeadAndContract(
          libraryName: libCtrl.text.trim(),
          ownerName: ownerCtrl.text.trim(),
          phone: phoneCtrl.text.trim(),
          email: emailCtrl.text.trim(),
          city: cityCtrl.text.trim(),
          selectedPlanId: planId,
          selectedPlanName: planName,
          billingTerm: term.code,
          totalPayable: totalPayable,
          seatsRequested: int.tryParse(seatLimit) ?? 0,
          branchesRequested: int.tryParse(branchLimit) ?? 1,
          modulesSelected: moduleTitles,
          contractTemplateId: template.id,
          contractId: contractId,
          contractAccepted: true,
        );
        final waMsg =
            'Hi ${catalog.salesContact.ownerName}! 👋\n'
            'I generated my LibSpace Agreement *$contractId*:\n'
            '• Library: ${libCtrl.text.trim()} (${cityCtrl.text.trim()})\n'
            '• Plan: $planName (${term.label})\n'
            '• Total: $totalStr\n'
            'Please activate my workspace!';
        await _launchUri(
          'https://wa.me/${catalog.salesContact.cleanWhatsapp}?text=${Uri.encodeComponent(waMsg)}',
        );
        if (ctx.mounted) Navigator.pop(ctx);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Request $contractId sent for Super-Admin Review (${catalog.salesContact.ownerName}) ✓'),
              backgroundColor: const Color(0xFF059669),
            ),
          );
        }
      } catch (e) {
        setDlg(() {
          submitting = false;
          inlineError = 'Could not submit: $e';
        });
      }
    }

    String renderText() => template.render(
          contact: catalog.salesContact,
          clientLibraryName: libCtrl.text.trim(),
          clientOwnerName: ownerCtrl.text.trim(),
          clientPhone: phoneCtrl.text.trim(),
          clientEmail: emailCtrl.text.trim(),
          clientCity: cityCtrl.text.trim(),
          planName: planName,
          billingTermLabel: '${term.label} (${term.durationLabel})',
          seatLimit: seatLimit,
          studentLimit: studentLimit,
          branchLimit: branchLimit,
          includedModules: moduleTitles.join(', '),
          totalPayable: totalStr,
          effectiveDate: effDate,
          expiryDate: expDate,
          contractId: contractId,
        );

    void disposeCtrls() {
      libCtrl.dispose();
      ownerCtrl.dispose();
      phoneCtrl.dispose();
      emailCtrl.dispose();
      cityCtrl.dispose();
    }

    if (isPhone) {
      showModalBottomSheet<void>(
        useRootNavigator: true,
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setDlg) {
            final rendered = renderText();
            return Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
              child: FractionallySizedBox(
                heightFactor: 0.92,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 8, 6),
                        child: Row(
                          children: [
                            const Icon(Icons.description_outlined, color: Color(0xFF0F766E)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Instant Agreement • $planName',
                                style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.pop(ctx),
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      Expanded(
                        child: SingleChildScrollView(
                          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.all(16),
                          child: buildBody(ctx, setDlg, rendered, true),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(12, 10, 12, 10 + MediaQuery.paddingOf(ctx).bottom),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(top: BorderSide(color: Colors.grey.shade200)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: submitting ? null : () => handleDownloadPdf(rendered),
                                icon: const Icon(Icons.picture_as_pdf_outlined, size: 17),
                                label: const Text('PDF', overflow: TextOverflow.ellipsis),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: FilledButton.icon(
                                onPressed: submitting ? null : () => handleSubmit(ctx, setDlg),
                                icon: const Icon(Icons.verified_outlined, size: 17),
                                label: Text(
                                  submitting ? 'Sending...' : 'Accept & WhatsApp',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ).then((_) => disposeCtrls());
      return;
    }

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) {
          final rendered = renderText();
          return AlertDialog(
            title: Row(
              children: [
                const Icon(Icons.description_outlined, color: Color(0xFF0F766E)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Instant Agreement • $planName',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 640,
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                child: buildBody(ctx, setDlg, rendered, false),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
              OutlinedButton.icon(
                onPressed: submitting ? null : () => handleDownloadPdf(rendered),
                icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                label: const Text('Download PDF'),
              ),
              FilledButton.icon(
                onPressed: submitting ? null : () => handleSubmit(ctx, setDlg),
                icon: const Icon(Icons.verified_outlined, size: 18),
                label: Text(submitting ? 'Sending...' : 'Accept & Send on WhatsApp'),
              ),
            ],
          );
        },
      ),
    ).then((_) => disposeCtrls());
  }

  @override
  Widget build(BuildContext context) {
    if (!TenantConfig.isDemoMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(Routes.exploreLibrary);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final catalogAsync = ref.watch(salesCatalogProvider);
    final contractsAsync = ref.watch(contractTemplatesProvider);
    final catalog = catalogAsync.asData?.value ?? SalesCatalogConfig.defaultConfig();
    final contracts = contractsAsync.asData?.value ?? ContractTemplatesConfig.defaultConfig();
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    // Ensure selected term is never stuck on hidden buyout option.
    final effectiveSelectedTerm =
        (_selectedTerm == BillingTerm.lifetimeBuyout && !catalog.rateCard.showBuyoutOption)
            ? BillingTerm.yearly
            : _selectedTerm;
    final effectiveCustomTerm =
        (_customTerm == BillingTerm.lifetimeBuyout && !catalog.rateCard.showBuyoutOption)
            ? BillingTerm.yearly
            : _customTerm;

    final termPlans = catalog.plans
        .where((p) =>
            p.isPublic &&
            p.billingTerm == effectiveSelectedTerm &&
            (catalog.rateCard.showBuyoutOption ||
                p.billingTerm != BillingTerm.lifetimeBuyout))
        .toList()
      ..sort((a, b) {
        final byOrder = a.sortOrder.compareTo(b.sortOrder);
        if (byOrder != 0) return byOrder;
        return a.price.compareTo(b.price);
      });

    final availableTiers = <String>[];
    for (final p in termPlans) {
      final tier = _extractTierLabel(p);
      if (!availableTiers.contains(tier)) {
        availableTiers.add(tier);
      }
    }
    final effectiveTier = (_selectedTier != 'all' && !availableTiers.contains(_selectedTier))
        ? 'all'
        : _selectedTier;

    final visiblePlans = effectiveTier == 'all'
        ? termPlans
        : termPlans.where((p) => _extractTierLabel(p) == effectiveTier).toList();

    final activeAddons = catalog.addons.where((a) => a.isActive).toList();
    final customTotal = catalog.rateCard.calculateCustomTotal(
      term: effectiveCustomTerm,
      seats: _customSeats,
      branches: _customBranches,
      selectedModulesCount: _selectedModules.length,
    );

    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPad = screenWidth < 600
        ? 14.0
        : screenWidth < 1100
            ? 24.0
            : 32.0;
    final crossAxisCount = screenWidth >= 1400
        ? 4
        : screenWidth >= 1024
            ? 3
            : screenWidth >= 640
                ? 2
                : 1;

    Widget buildPlanCard(DynamicSaasPlan p) {
      final modTitles = activeAddons
          .where((a) => p.includedFeatures[a.key] == true)
          .map((a) => a.title)
          .toList();
      return Card(
        margin: EdgeInsets.zero,
        elevation: p.isFeatured ? 4 : 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: p.isFeatured ? const Color(0xFF0F766E) : const Color(0xFFE2E8F0),
            width: p.isFeatured ? 2 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (p.badge.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: p.billingTerm == BillingTerm.lifetimeBuyout
                        ? const Color(0xFF7C3AED).withValues(alpha: 0.12)
                        : const Color(0xFF0F766E).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    p.badge,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: p.billingTerm == BillingTerm.lifetimeBuyout
                          ? const Color(0xFF7C3AED)
                          : const Color(0xFF0F766E),
                    ),
                  ),
                ),
              Text(p.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(p.subtitle, style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700)),
              const SizedBox(height: 12),
              Text(
                p.formattedPrice(),
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
              ),
              Text(
                p.effectiveMonthlyLabel(),
                style: const TextStyle(fontSize: 12, color: Color(0xFF0F766E), fontWeight: FontWeight.w600),
              ),
              const Divider(height: 22),
              ...p.highlights.map(
                (h) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_rounded, size: 15, color: Color(0xFF059669)),
                      const SizedBox(width: 6),
                      Expanded(child: Text(h, style: const TextStyle(fontSize: 12.5))),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _openContractFlow(
                    catalog: catalog,
                    contracts: contracts,
                    planId: p.id,
                    planName: p.name,
                    term: p.billingTerm,
                    totalPayable: p.price,
                    seatLimit: p.maxSeats <= 0 ? 'Unlimited' : '${p.maxSeats}',
                    studentLimit: p.maxStudents <= 0 ? 'Unlimited' : '${p.maxStudents}',
                    branchLimit: p.maxBranches <= 0 ? 'Unlimited' : '${p.maxBranches}',
                    moduleTitles: modTitles,
                    highlights: p.highlights,
                    contractTemplateId: p.contractTemplateId,
                  ),
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('Instant Contract & Activate'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final effectiveCrossAxisCount = visiblePlans.length == 1
        ? 1
        : visiblePlans.length == 2 && crossAxisCount > 2
            ? 2
            : crossAxisCount;
    final planRows = <Widget>[];
    for (var i = 0; i < visiblePlans.length; i += effectiveCrossAxisCount) {
      final slice = visiblePlans.skip(i).take(effectiveCrossAxisCount).toList();
      if (effectiveCrossAxisCount == 1) {
        planRows.add(
          Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: buildPlanCard(slice.first),
            ),
          ),
        );
      } else {
        planRows.add(
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var j = 0; j < effectiveCrossAxisCount; j++) ...[
                  if (j > 0) const SizedBox(width: 16),
                  Expanded(
                    child: j < slice.length
                        ? buildPlanCard(slice[j])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        );
      }
      if (i + effectiveCrossAxisCount < visiblePlans.length) {
        planRows.add(const SizedBox(height: 16));
      }
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.login);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(Routes.login);
            }
          },
        ),
        title: Text(
          screenWidth < 600
              ? 'Plans & Contracts'
              : 'LibSpace Plans, Custom Pack & Contracts',
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          TextButton.icon(
            onPressed: () => context.push(Routes.publicFeatures),
            icon: const Icon(Icons.auto_awesome_outlined, size: 17),
            label: Text(screenWidth < 520 ? 'Features' : 'Full Features'),
          ),
          TextButton.icon(
            onPressed: () => context.go(Routes.login),
            icon: const Icon(Icons.login_rounded, size: 17),
            label: Text(screenWidth < 520 ? 'Login' : 'Demo Login'),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          horizontalPad,
          16,
          horizontalPad,
          80 + MediaQuery.of(context).padding.bottom,
        ),
        children: [
              if (catalog.promoBanner.enabled)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0F172A), Color(0xFF0F766E)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      if (catalog.promoBanner.badge.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            catalog.promoBanner.badge,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black),
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              catalog.promoBanner.title,
                              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                            ),
                            if (catalog.promoBanner.subtitle.isNotEmpty)
                              Text(
                                catalog.promoBanner.subtitle,
                                style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 12.5),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              // Term Switcher (Serial: Quarterly -> Half-Yearly -> Yearly [Default])
              Center(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SegmentedButton<BillingTerm>(
                    segments: [
                      ButtonSegment(
                        value: BillingTerm.quarterly,
                        label: Text(screenWidth < 480 ? '3M' : 'Quarterly (3M)'),
                      ),
                      ButtonSegment(
                        value: BillingTerm.halfYearly,
                        label: Text(screenWidth < 480 ? '6M' : 'Half-Yearly (6M)'),
                      ),
                      ButtonSegment(
                        value: BillingTerm.yearly,
                        label: Text(screenWidth < 480 ? 'Yearly (-20%)' : 'Yearly (Save 20%)'),
                      ),
                      if (catalog.rateCard.showBuyoutOption)
                        ButtonSegment(
                          value: BillingTerm.lifetimeBuyout,
                          label: Text(screenWidth < 480 ? 'Full Buyout' : 'Entire System Sell'),
                        ),
                    ],
                    selected: {effectiveSelectedTerm},
                    onSelectionChanged: (s) => setState(() {
                      _selectedTerm = s.first;
                      _selectedTier = 'all';
                    }),
                  ),
                ),
              ),
              if (availableTiers.length > 1) ...[
                const SizedBox(height: 12),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text('All Plans (${termPlans.length})'),
                        selected: effectiveTier == 'all',
                        onSelected: (_) => setState(() => _selectedTier = 'all'),
                      ),
                      for (final tier in availableTiers)
                        ChoiceChip(
                          label: Text(tier),
                          selected: effectiveTier == tier,
                          onSelected: (_) => setState(() => _selectedTier = tier),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 18),

              // Full-width responsive equal-height plans grid
              if (visiblePlans.isEmpty)
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        Icon(Icons.event_note_outlined, size: 36, color: Colors.grey.shade500),
                        const SizedBox(height: 8),
                        Text(
                          'No preset ${effectiveSelectedTerm.label} plans published yet.',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Switch billing cycle above or build a tailored quote using Custom Pack below.',
                          style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...planRows,

              if (catalog.rateCard.showCustomPackBuilder) ...[
                const SizedBox(height: 24),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Build Your Own Custom Pack',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Slide your exact seat count, branches, and modules — get an instant contract & quote.',
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ChoiceChip(
                              label: const Text('Quarterly (3M)'),
                              selected: effectiveCustomTerm == BillingTerm.quarterly,
                              onSelected: (_) => setState(() => _customTerm = BillingTerm.quarterly),
                            ),
                            ChoiceChip(
                              label: const Text('Half-Yearly (6M)'),
                              selected: effectiveCustomTerm == BillingTerm.halfYearly,
                              onSelected: (_) => setState(() => _customTerm = BillingTerm.halfYearly),
                            ),
                            ChoiceChip(
                              label: const Text('Yearly (12M)'),
                              selected: effectiveCustomTerm == BillingTerm.yearly,
                              onSelected: (_) => setState(() => _customTerm = BillingTerm.yearly),
                            ),
                            if (catalog.rateCard.showBuyoutOption)
                              ChoiceChip(
                                label: const Text('Entire System Sell (One-Time)'),
                                selected: effectiveCustomTerm == BillingTerm.lifetimeBuyout,
                                onSelected: (_) => setState(() => _customTerm = BillingTerm.lifetimeBuyout),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text('Seat Capacity: $_customSeats Desks', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Slider(
                          min: 30,
                          max: 1000,
                          divisions: 97,
                          value: _customSeats.toDouble(),
                          label: '$_customSeats seats',
                          onChanged: (v) => setState(() => _customSeats = v.round()),
                        ),
                        Text('Branches: $_customBranches', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Slider(
                          min: 1,
                          max: 10,
                          divisions: 9,
                          value: _customBranches.toDouble(),
                          label: '$_customBranches branch(es)',
                          onChanged: (v) => setState(() => _customBranches = v.round()),
                        ),
                        const SizedBox(height: 6),
                        const Text('Select Modules:', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: activeAddons.map((a) {
                            final selected = _selectedModules.contains(a.key);
                            return FilterChip(
                              label: Text(a.title, style: const TextStyle(fontSize: 12)),
                              selected: selected,
                              onSelected: (v) => setState(() {
                                if (v) {
                                  _selectedModules.add(a.key);
                                } else {
                                  _selectedModules.remove(a.key);
                                }
                              }),
                            );
                          }).toList(),
                        ),
                        const Divider(height: 24),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Estimated ${effectiveCustomTerm.label} Total',
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                                ),
                                Text(
                                  inr.format(customTotal),
                                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF0F766E)),
                                ),
                              ],
                            ),
                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                FilledButton.icon(
                                  onPressed: () {
                                    final modTitles = activeAddons
                                        .where((a) => _selectedModules.contains(a.key))
                                        .map((a) => a.title)
                                        .toList();
                                    _openContractFlow(
                                      catalog: catalog,
                                      contracts: contracts,
                                      planId: 'custom_${effectiveCustomTerm.code}',
                                      planName: 'Custom Pack ($_customSeats Seats)',
                                      term: effectiveCustomTerm,
                                      totalPayable: customTotal,
                                      seatLimit: '$_customSeats',
                                      studentLimit: '$_customSeats',
                                      branchLimit: '$_customBranches',
                                      moduleTitles: modTitles,
                                      contractTemplateId: effectiveCustomTerm == BillingTerm.lifetimeBuyout
                                          ? 'system_buyout_full'
                                          : 'custom_pack',
                                    );
                                  },
                                  icon: const Icon(Icons.description_outlined),
                                  label: const Text('Generate Instant Contract'),
                                ),
                                OutlinedButton.icon(
                                  onPressed: () {
                                    final msg =
                                        'Hi ${catalog.salesContact.ownerName}! I built a Custom LibSpace Pack:\n'
                                        '• Term: ${effectiveCustomTerm.label}\n'
                                        '• Seats: $_customSeats | Branches: $_customBranches\n'
                                        '• Modules: ${_selectedModules.length}\n'
                                        '• Estimated Total: ${inr.format(customTotal)}\n'
                                        'Please share setup steps.';
                                    _launchUri(
                                      'https://wa.me/${catalog.salesContact.cleanWhatsapp}?text=${Uri.encodeComponent(msg)}',
                                    );
                                  },
                                  icon: const Icon(Icons.chat_bubble_outline),
                                  label: const Text('Get Quote on WhatsApp'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              // Persistent Owner Contact Card
              if (catalog.salesContact.showOwnerDock) ...[
                const SizedBox(height: 24),
                Card(
                  color: const Color(0xFF0F172A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${catalog.salesContact.ownerName} • ${catalog.salesContact.ownerTitle}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${catalog.salesContact.email} • +91 ${catalog.salesContact.cleanPhone} • ${catalog.salesContact.supportHours}',
                              style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 12.5),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              catalog.salesContact.bookingNote,
                              style: const TextStyle(color: Color(0xFF5EEAD4), fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                              onPressed: () => _launchUri(
                                'https://wa.me/${catalog.salesContact.cleanWhatsapp}?text=${Uri.encodeComponent("Hi ${catalog.salesContact.ownerName}, I would like a 10-min LibSpace setup & walkthrough!")}',
                              ),
                              icon: const Icon(Icons.chat_bubble_outline, size: 17),
                              label: const Text('WhatsApp Owner'),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white38)),
                              onPressed: () => _launchUri('tel:${catalog.salesContact.cleanPhone}'),
                              icon: const Icon(Icons.phone_outlined, size: 17),
                              label: const Text('Call Helpline'),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white38)),
                              onPressed: () => _launchUri('mailto:${catalog.salesContact.email}?subject=LibSpace%20Setup%20Inquiry'),
                              icon: const Icon(Icons.email_outlined, size: 17),
                              label: const Text('Email'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width < 600
          ? Container(
              padding: EdgeInsets.fromLTRB(
                12,
                8,
                12,
                8 + MediaQuery.paddingOf(context).bottom,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.go(Routes.login),
                      icon: const Icon(Icons.rocket_launch_outlined, size: 17),
                      label: const Text('Try Admin Demo', overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                      onPressed: () => _launchUri(
                        'https://wa.me/${catalog.salesContact.cleanWhatsapp}?text=${Uri.encodeComponent("Hi ${catalog.salesContact.ownerName}, I reviewed LibSpace Plans & would like to activate a workspace!")}',
                      ),
                      icon: const Icon(Icons.chat_bubble_outline, size: 17),
                      label: const Text('WhatsApp Owner', overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
            )
          : null,
    ),
    );
  }
}
