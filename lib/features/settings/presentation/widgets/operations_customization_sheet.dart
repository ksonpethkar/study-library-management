import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:study_library/core/utils/error_formatter.dart';

/// Unified, zero-bloat Operations & Management Customization Sheet.
/// Persists all module-wise operational workflow rules in a single document:
/// `libraries/{libraryId}/settings/operations` (1 read on open, 1 write on save).
class OperationsCustomizationSheet extends StatefulWidget {
  final String libraryId;

  const OperationsCustomizationSheet({
    super.key,
    required this.libraryId,
  });

  static Future<void> show(BuildContext context, String libraryId) {
    if (libraryId.isEmpty) return Future.value();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => OperationsCustomizationSheet(libraryId: libraryId),
    );
  }

  @override
  State<OperationsCustomizationSheet> createState() =>
      _OperationsCustomizationSheetState();
}

class _OperationsCustomizationSheetState
    extends State<OperationsCustomizationSheet> {
  bool _isLoading = true;
  bool _isSaving = false;

  // Module-wise operational customization flags
  bool _planAutoRenewalRules = true;
  bool _planDynamicDiscounts = true;
  bool _receiptCustomTaxHeader = true;
  bool _expenseCustomCategories = true;
  bool _qrQuickRenewAction = true;
  bool _announcementScheduledPublish = false;
  bool _announcementActiveOnlyTarget = true;
  bool _holidayAutoBanner = true;
  bool _holidayAutoExtendValidity = false;
  bool _feedbackPriorityTagging = true;
  bool _waitlistAutoMatchSection = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('settings')
          .doc('operations')
          .get();
      final d = doc.data() ?? const <String, dynamic>{};
      if (mounted) {
        setState(() {
          _planAutoRenewalRules = d['planAutoRenewalRules'] as bool? ?? true;
          _planDynamicDiscounts = d['planDynamicDiscounts'] as bool? ?? true;
          _receiptCustomTaxHeader = d['receiptCustomTaxHeader'] as bool? ?? true;
          _expenseCustomCategories = d['expenseCustomCategories'] as bool? ?? true;
          _qrQuickRenewAction = d['qrQuickRenewAction'] as bool? ?? true;
          _announcementScheduledPublish =
              d['announcementScheduledPublish'] as bool? ?? false;
          _announcementActiveOnlyTarget =
              d['announcementActiveOnlyTarget'] as bool? ?? true;
          _holidayAutoBanner = d['holidayAutoBanner'] as bool? ?? true;
          _holidayAutoExtendValidity =
              d['holidayAutoExtendValidity'] as bool? ?? false;
          _feedbackPriorityTagging =
              d['feedbackPriorityTagging'] as bool? ?? true;
          _waitlistAutoMatchSection =
              d['waitlistAutoMatchSection'] as bool? ?? true;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(widget.libraryId)
          .collection('settings')
          .doc('operations')
          .set({
        'planAutoRenewalRules': _planAutoRenewalRules,
        'planDynamicDiscounts': _planDynamicDiscounts,
        'receiptCustomTaxHeader': _receiptCustomTaxHeader,
        'expenseCustomCategories': _expenseCustomCategories,
        'qrQuickRenewAction': _qrQuickRenewAction,
        'announcementScheduledPublish': _announcementScheduledPublish,
        'announcementActiveOnlyTarget': _announcementActiveOnlyTarget,
        'holidayAutoBanner': _holidayAutoBanner,
        'holidayAutoExtendValidity': _holidayAutoExtendValidity,
        'feedbackPriorityTagging': _feedbackPriorityTagging,
        'waitlistAutoMatchSection': _waitlistAutoMatchSection,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        HapticFeedback.lightImpact();
        Navigator.pop(context);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            const SnackBar(
              content: Text('Operations & Management rules saved! ✅'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.green,
            ),
          );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'settings');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Widget _tile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile.adaptive(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      secondary: Icon(icon, color: color, size: 20),
      title: Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11.5)),
      value: value,
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;
    return SafeArea(
      child: Center(
        heightFactor: 1.0,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 540,
            maxHeight: MediaQuery.of(context).size.height * 0.86,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.tune_rounded, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Operations Rules & Customization',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Divider(height: 12),
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _tile(
                            icon: Icons.autorenew_rounded,
                            color: Colors.blue,
                            title: 'Plans: Auto-Renewal Rules',
                            subtitle: 'Continuous cycle extension on advance & grace renewals',
                            value: _planAutoRenewalRules,
                            onChanged: (v) => setState(() => _planAutoRenewalRules = v),
                          ),
                          _tile(
                            icon: Icons.percent_rounded,
                            color: Colors.indigo,
                            title: 'Plans: Dynamic Multi-Month Discounts',
                            subtitle: 'Highlight savings tips on 3- & 6-month plans',
                            value: _planDynamicDiscounts,
                            onChanged: (v) => setState(() => _planDynamicDiscounts = v),
                          ),
                          _tile(
                            icon: Icons.receipt_long_rounded,
                            color: Colors.green,
                            title: 'Receipts: Custom Branding & Tax Header',
                            subtitle: 'Include GSTIN, SAC & custom template header on PDFs',
                            value: _receiptCustomTaxHeader,
                            onChanged: (v) => setState(() => _receiptCustomTaxHeader = v),
                          ),
                          _tile(
                            icon: Icons.category_rounded,
                            color: Colors.teal,
                            title: 'Finance: Custom Expense Categories',
                            subtitle: 'Allow library-specific operating cost labels & templates',
                            value: _expenseCustomCategories,
                            onChanged: (v) => setState(() => _expenseCustomCategories = v),
                          ),
                          _tile(
                            icon: Icons.qr_code_scanner_rounded,
                            color: const Color(0xFF0D9488),
                            title: 'QR Pass: Quick Renew / Pay Flow',
                            subtitle: 'Show 1-tap Renew & Collect button after scanning expired pass',
                            value: _qrQuickRenewAction,
                            onChanged: (v) => setState(() => _qrQuickRenewAction = v),
                          ),
                          _tile(
                            icon: Icons.schedule_send_rounded,
                            color: Colors.amber.shade800,
                            title: 'Announcements: Scheduled Publishing',
                            subtitle: 'Queue notice board alerts for morning release',
                            value: _announcementScheduledPublish,
                            onChanged: (v) => setState(() => _announcementScheduledPublish = v),
                          ),
                          _tile(
                            icon: Icons.filter_alt_rounded,
                            color: Colors.deepOrange,
                            title: 'Announcements: Active Students Only',
                            subtitle: 'Target broadcasts only to active & grace members',
                            value: _announcementActiveOnlyTarget,
                            onChanged: (v) => setState(() => _announcementActiveOnlyTarget = v),
                          ),
                          _tile(
                            icon: Icons.event_busy_rounded,
                            color: Colors.red,
                            title: 'Holidays: Auto Student Banner',
                            subtitle: 'Show closure banner automatically on Student Home',
                            value: _holidayAutoBanner,
                            onChanged: (v) => setState(() => _holidayAutoBanner = v),
                          ),
                          _tile(
                            icon: Icons.date_range_rounded,
                            color: Colors.redAccent,
                            title: 'Holidays: Offer 1-Day Validity Extension',
                            subtitle: 'Prompt admin whether closed day extends active passes',
                            value: _holidayAutoExtendValidity,
                            onChanged: (v) => setState(() => _holidayAutoExtendValidity = v),
                          ),
                          _tile(
                            icon: Icons.flag_rounded,
                            color: const Color(0xFF7C3AED),
                            title: 'Feedback: Priority Tagging',
                            subtitle: 'Group complaints by priority (AC, Noise, Cleanliness)',
                            value: _feedbackPriorityTagging,
                            onChanged: (v) => setState(() => _feedbackPriorityTagging = v),
                          ),
                          _tile(
                            icon: Icons.chair_alt_rounded,
                            color: const Color(0xFF6366F1),
                            title: 'Waiting List: Auto-Match by Section',
                            subtitle: 'Prefer waiting students matching the released desk section',
                            value: _waitlistAutoMatchSection,
                            onChanged: (v) => setState(() => _waitlistAutoMatchSection = v),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: (_isLoading || _isSaving) ? null : _save,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.save_rounded, size: 18),
                  label: Text(_isSaving ? 'Saving Rules...' : 'Save Customization Rules'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
