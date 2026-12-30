import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/models/sales_catalog_models.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/services/sales_catalog_service.dart';
import 'package:study_library/core/utils/external_link_helper.dart';

/// Public zero-auth System Capabilities, Guided 3-Step Tour & ROI Calculator
/// streamed live from Super-Admin HQ (`platform_config/sales_catalog`).
class PublicSystemShowcaseScreen extends ConsumerStatefulWidget {
  const PublicSystemShowcaseScreen({super.key});

  @override
  ConsumerState<PublicSystemShowcaseScreen> createState() =>
      _PublicSystemShowcaseScreenState();
}

class _PublicSystemShowcaseScreenState
    extends ConsumerState<PublicSystemShowcaseScreen> {
  int _selectedSectionIdx = 0;
  bool _tourDismissed = false;
  double? _roiSeats;
  double? _roiFee;
  double? _savedStudents;

  IconData _iconForKey(String key) {
    switch (key) {
      case 'student':
        return Icons.badge_outlined;
      case 'auto':
        return Icons.auto_awesome_outlined;
      case 'support':
        return Icons.verified_user_outlined;
      default:
        return Icons.admin_panel_settings_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!TenantConfig.isDemoMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(Routes.exploreLibrary);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final catalog = ref.watch(salesCatalogProvider).asData?.value ??
        SalesCatalogConfig.defaultConfig();
    final sc = catalog.showcase;
    final contact = catalog.salesContact;
    final sections = sc.sections.where((s) => s.isVisible).toList();
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    final seats = _roiSeats ?? sc.roiDefaultSeats.toDouble();
    final fee = _roiFee ?? sc.roiDefaultMonthlyFee.toDouble();
    final savedStudents = _savedStudents ?? 4.0;
    final monthlyRecovered = (savedStudents.round() * fee.round());
    final yearlyRecovered = monthlyRecovered * 12;

    if (_selectedSectionIdx >= sections.length && sections.isNotEmpty) {
      _selectedSectionIdx = 0;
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
          MediaQuery.sizeOf(context).width < 520
              ? 'Why LibSpace'
              : 'Why LibSpace • Complete System',
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          FilledButton.tonalIcon(
            onPressed: () => context.push(Routes.publicPlans),
            icon: const Icon(Icons.sell_outlined, size: 17),
            label: Text(
              MediaQuery.sizeOf(context).width < 460 ? 'Plans' : 'Plans & Contract',
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1060),
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              80 + MediaQuery.of(context).padding.bottom,
            ),
            children: [
              // Guided 3-Step Demo Tour Banner
              if (sc.showTourBanner && !_tourDismissed && sc.tourSteps.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F766E).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF0F766E).withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.route_rounded, color: Color(0xFF0F766E), size: 18),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Guided 3-Step Demo Tour',
                              style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0F766E)),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => setState(() => _tourDismissed = true),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: sc.tourSteps
                            .map((step) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Material(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () {
                                        if (step.toLowerCase().contains('contract') ||
                                            step.toLowerCase().contains('pack') ||
                                            step.toLowerCase().contains('plan')) {
                                          context.push(Routes.publicPlans);
                                        } else {
                                          context.go(Routes.login);
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: const Color(0xFF0F766E).withValues(alpha: 0.25),
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.play_circle_outline, size: 17, color: Color(0xFF0F766E)),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                step,
                                                style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(Icons.chevron_right_rounded, size: 18, color: Color(0xFF0F766E)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),

              // Section Selector Tabs
              if (sections.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(sections.length, (i) {
                    final s = sections[i];
                    final selected = i == _selectedSectionIdx;
                    return ChoiceChip(
                      avatar: Icon(_iconForKey(s.iconKey), size: 16),
                      label: Text(s.title),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedSectionIdx = i),
                    );
                  }),
                ),
                const SizedBox(height: 14),
                Builder(
                  builder: (_) {
                    final activeSec = sections[_selectedSectionIdx];
                    final items = activeSec.items.where((i) => i.isVisible).toList();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(activeSec.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                        if (activeSec.subtitle.isNotEmpty)
                          Text(activeSec.subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: items.map((item) => SizedBox(
                                width: MediaQuery.sizeOf(context).width < 600 ? double.infinity : 325,
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item.title,
                                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                                              ),
                                            ),
                                            if (item.badge.isNotEmpty)
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFF0F766E).withValues(alpha: 0.12),
                                                  borderRadius: BorderRadius.circular(6),
                                                ),
                                                child: Text(
                                                  item.badge,
                                                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF0F766E)),
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          item.description,
                                          style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700, height: 1.4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )).toList(),
                        ),
                      ],
                    );
                  },
                ),
              ],

              // Interactive ROI Calculator
              if (sc.showRoiCalculator) ...[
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
                          'Monthly Fee Recovery & Profit Estimator',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(sc.roiHeadline, style: const TextStyle(fontSize: 13, color: Color(0xFF0F766E), fontWeight: FontWeight.w600)),
                        const SizedBox(height: 12),
                        Text('Total Desks in Library: ${seats.round()}', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Slider(
                          min: 30,
                          max: 600,
                          divisions: 57,
                          value: seats.clamp(30, 600),
                          onChanged: (v) => setState(() => _roiSeats = v),
                        ),
                        Text('Monthly Fee per Desk: ${inr.format(fee.round())}', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Slider(
                          min: 500,
                          max: 3000,
                          divisions: 25,
                          value: fee.clamp(500, 3000),
                          onChanged: (v) => setState(() => _roiFee = v),
                        ),
                        Text('Renewals / Pending Dues / Empty Seats Saved per Month: ${savedStudents.round()} students', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Slider(
                          min: 1,
                          max: 20,
                          divisions: 19,
                          value: savedStudents.clamp(1, 20),
                          onChanged: (v) => setState(() => _savedStudents = v),
                        ),
                        const Divider(height: 20),
                        Wrap(
                          spacing: 16,
                          runSpacing: 10,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${savedStudents.round()} students × ${inr.format(fee.round())} = ${inr.format(monthlyRecovered)}/mo recovered',
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  'Extra Annual Income: ${inr.format(yearlyRecovered)}/year',
                                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF059669)),
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Even 1 saved renewal per month covers your entire software cost!',
                                  style: TextStyle(fontSize: 12, color: Color(0xFF0F766E), fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            FilledButton.icon(
                              onPressed: () => context.push(Routes.publicPlans),
                              icon: const Icon(Icons.description_outlined),
                              label: const Text('Build Custom Pack & Instant Contract'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              // Super-Admin Approval & Owner Contact Footer
              const SizedBox(height: 20),
              Card(
                color: const Color(0xFF0F172A),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Wrap(
                    spacing: 14,
                    runSpacing: 12,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${contact.ownerName} • ${contact.ownerTitle}',
                            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'All activation requests go to Super-Admin HQ for review before workspace access.',
                            style: const TextStyle(color: Color(0xFF5EEAD4), fontSize: 12),
                          ),
                          Text(
                            '${contact.email} • +91 ${contact.cleanPhone}',
                            style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 12),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                            onPressed: () => ExternalLinkHelper.openWhatsApp(
                              context,
                              phone: contact.cleanWhatsapp,
                              message:
                                  'Hi ${contact.ownerName}, I reviewed LibSpace features and would like a quote.\n'
                                  '• Total Seats: ${seats.round()}\n'
                                  '• Avg Monthly Fee: ${inr.format(fee.round())}\n'
                                  '• Est. Monthly Recovery: ${inr.format(monthlyRecovered)}\n'
                                  'Please share the best plan & setup details.',
                            ),
                            icon: const Icon(Icons.chat_bubble_outline, size: 17),
                            label: const Text('Get Quote on WhatsApp'),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white38)),
                            onPressed: () => ExternalLinkHelper.dialPhone(
                              context,
                              phone: contact.cleanPhone,
                            ),
                            icon: const Icon(Icons.phone_outlined, size: 17),
                            label: const Text('Call'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: (MediaQuery.sizeOf(context).width < 600 && contact.showOwnerDock)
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
                      label: const Text('Try Demo', overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.outlined(
                    tooltip: 'Call Owner',
                    onPressed: () => ExternalLinkHelper.dialPhone(
                      context,
                      phone: contact.cleanPhone,
                    ),
                    icon: const Icon(Icons.phone_outlined, size: 19),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF16A34A)),
                      onPressed: () => ExternalLinkHelper.openWhatsApp(
                        context,
                        phone: contact.cleanWhatsapp,
                        message:
                            'Hi ${contact.ownerName}, I reviewed LibSpace features and would like a quote.\n'
                            '• Total Seats: ${seats.round()}\n'
                            '• Avg Monthly Fee: ${inr.format(fee.round())}\n'
                            '• Est. Monthly Recovery: ${inr.format(monthlyRecovered)}\n'
                            'Please share the best plan & setup details.',
                      ),
                      icon: const Icon(Icons.chat_bubble_outline, size: 17),
                      label: const Text(
                        'Get Quote',
                        overflow: TextOverflow.ellipsis,
                      ),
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
