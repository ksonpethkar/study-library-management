import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/widgets/confirm_action_dialog.dart';
import 'package:study_library/features/super_admin/data/saas_package_models.dart';
import 'package:study_library/models/library_model.dart';

class PackageMakerSheet extends StatefulWidget {
  final LibraryModel library;
  const PackageMakerSheet({super.key, required this.library});

  static Future<void> show(BuildContext context, LibraryModel library) {
    return showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => PackageMakerSheet(library: library),
    );
  }

  @override
  State<PackageMakerSheet> createState() => _PackageMakerSheetState();
}

class _PackageMakerSheetState extends State<PackageMakerSheet> {
  late SaasBasePack _basePack;
  late int _maxStudents;
  late int _maxSeats;
  late int _maxStaff;
  late int _maxBranches;
  late Map<String, bool> _features;
  int _cycleMonths = 1;
  SaasDiscountType _discountType = SaasDiscountType.none;
  final _discountCtrl = TextEditingController(text: '0');
  final _dealNoteCtrl = TextEditingController();
  bool _applyGst = false;
  bool _isSaving = false;
  String? _errorMsg;

  @override
  void initState() {
    super.initState();
    _basePack = SaasBasePack.byCode(widget.library.saasPlan);
    _maxStudents = widget.library.maxStudents;
    _maxSeats = widget.library.maxSeats;
    _maxStaff = widget.library.maxStaff;
    _maxBranches = widget.library.maxBranches;
    _features = {
      for (final f in SaasAddonFeature.catalog)
        f.key: widget.library.enabledFeatures[f.key] ??
            (_basePack.includedFeatures[f.key] ?? false),
    };
  }

  @override
  void dispose() {
    _discountCtrl.dispose();
    _dealNoteCtrl.dispose();
    super.dispose();
  }

  void _selectBasePack(SaasBasePack pack) {
    setState(() {
      _basePack = pack;
      _maxStudents = pack.maxStudents;
      _maxSeats = pack.maxSeats;
      _maxStaff = pack.maxStaff;
      _maxBranches = pack.maxBranches;
      _features = Map<String, bool>.from(pack.includedFeatures);
      if (pack.code == 'founder') {
        _discountType = SaasDiscountType.founderFree;
      } else if (_discountType == SaasDiscountType.founderFree) {
        _discountType = SaasDiscountType.none;
      }
    });
  }

  Future<void> _saveAsPreset(SaasPriceBreakdown calc) async {
    final nameCtrl = TextEditingController(text: '${_basePack.name} Custom');
    final messenger = ScaffoldMessenger.of(context);
    final presetName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save Custom Pack Preset'),
        content: TextField(
          controller: nameCtrl,
          decoration: const InputDecoration(
            labelText: 'Preset Name *',
            hintText: 'e.g. Pune 300-Seat Special',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, nameCtrl.text.trim()),
            child: const Text('Save Preset'),
          ),
        ],
      ),
    );
    nameCtrl.dispose();
    if (presetName == null || presetName.isEmpty) return;

    try {
      await FirebaseFirestore.instance.collection('saas_catalog_packs').add({
        'name': presetName,
        'baseCode': _basePack.code,
        'maxStudents': _maxStudents,
        'maxSeats': _maxSeats,
        'maxStaff': _maxStaff,
        'maxBranches': _maxBranches,
        'enabledFeatures': _features,
        'cycleMonths': _cycleMonths,
        'finalPayable': calc.finalPayable,
        'effectiveMonthly': calc.effectiveMonthly,
        'createdBy': FirebaseAuth.instance.currentUser?.email ?? 'super_admin',
        'createdAt': FieldValue.serverTimestamp(),
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text('Preset "$presetName" saved to catalog!'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } catch (e) {
      setState(() => _errorMsg = 'Failed to save preset: $e');
    }
  }

  Future<void> _applyToLibrary(SaasPriceBreakdown calc) async {
    final messenger = ScaffoldMessenger.of(context);
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    final beforeSummary = SaasPackageCalculator.summarizeLibraryPack(widget.library);
    final afterSummary =
        '${_basePack.code.toUpperCase()} • ${SaasPackageCalculator.formatCapLabel(_maxStudents)} Students • ${SaasPackageCalculator.formatCapLabel(_maxSeats)} Seats • ${SaasPackageCalculator.formatCapLabel(_maxBranches)} Branch(es) • ${inr.format(calc.finalPayable)} (${_cycleMonths}m)';

    final confirmed = await ConfirmActionDialog.show(
      context,
      title: 'Apply SaaS Package?',
      message: 'Update "${widget.library.name}" subscription, caps, and enabled features?',
      beforeLabel: beforeSummary,
      afterLabel: afterSummary,
      confirmLabel: 'Confirm & Apply',
    );
    if (!confirmed) return;

    setState(() {
      _isSaving = true;
      _errorMsg = null;
    });

    try {
      final db = FirebaseFirestore.instance;
      final adminEmail = FirebaseAuth.instance.currentUser?.email ?? 'super_admin';
      final now = DateTime.now();
      final nextDue = _basePack.code == 'trial'
          ? now.add(const Duration(days: 14))
          : now.add(Duration(days: 30 * _cycleMonths));
      final nextStatus = _basePack.code == 'trial' ? 'trialing' : 'active';
      final dealNote = _dealNoteCtrl.text.trim();

      final batch = db.batch();
      final libRef = db.collection('libraries').doc(widget.library.id);
      batch.update(libRef, {
        'saasPlan': _basePack.code,
        'subscriptionStatus': nextStatus,
        if (_basePack.code == 'trial') 'trialEndsAt': nextDue.toIso8601String(),
        if (_basePack.code != 'trial') 'nextDueDate': nextDue.toIso8601String(),
        'maxStudents': _maxStudents,
        'maxSeats': _maxSeats,
        'maxStaff': _maxStaff,
        'maxBranches': _maxBranches,
        'enabledFeatures': _features,
        'pendingRentUtr': FieldValue.delete(),
        'provisionalUnlockUntil': FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      final invRef = db.collection('saas_invoices').doc();
      batch.set(invRef, {
        'id': invRef.id,
        'libraryId': widget.library.id,
        'libraryName': widget.library.name,
        'ownerId': widget.library.ownerId,
        'planCode': _basePack.code,
        'cycleMonths': _cycleMonths,
        'grossAmount': calc.cycleGross,
        'cycleDiscountAmount': calc.cycleDiscountAmount,
        'manualDiscountAmount': calc.manualDiscountAmount,
        'discountType': _discountType.name,
        'discountReason': dealNote,
        'gstAmount': calc.gstAmount,
        'finalPayable': calc.finalPayable,
        'performedBy': adminEmail,
        'status': 'paid',
        'createdAt': FieldValue.serverTimestamp(),
      });

      final logRef = db.collection('saas_audit_log').doc();
      batch.set(logRef, {
        'action': 'apply_package',
        'libraryId': widget.library.id,
        'libraryName': widget.library.name,
        'summary': afterSummary,
        'dealNote': dealNote,
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();
      if (mounted) Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text('Updated ${widget.library.name} → ${_basePack.name} (${inr.format(calc.finalPayable)})'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _errorMsg = 'Failed to apply pack: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    final discVal = double.tryParse(_discountCtrl.text.trim()) ?? 0;
    final calc = SaasPackageCalculator.calculate(
      basePack: _basePack,
      targetMaxStudents: _maxStudents,
      targetMaxSeats: _maxSeats,
      targetMaxStaff: _maxStaff,
      targetMaxBranches: _maxBranches,
      selectedFeatures: _features,
      cycleMonths: _cycleMonths,
      discountType: _discountType,
      discountValue: discVal,
      gstPercent: _applyGst ? 18 : 0,
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.9,
          minChildSize: 0.55,
          maxChildSize: 0.96,
          builder: (_, scrollCtrl) => ListView(
            controller: scrollCtrl,
            padding: EdgeInsets.fromLTRB(
              18,
              12,
              18,
              24 + MediaQuery.of(context).viewInsets.bottom,
            ),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Custom Plan Builder — ${widget.library.name}',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(
                          'Mix Base Pack + Capacity Boosters + Feature Modules + Discount',
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(height: 20),

              // 1. Base Packs
              Text('1. Base Pack Preset', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: SaasBasePack.presets.map((p) {
                  final selected = _basePack.code == p.code;
                  return ChoiceChip(
                    selected: selected,
                    label: Text('${p.name} (${inr.format(p.monthlyPrice)})'),
                    onSelected: (_) => _selectBasePack(p),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // 2. Capacity Steppers
              Text('2. Capacity Caps (0 = Unlimited)', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              _CapStepperRow(
                label: 'Max Students',
                value: _maxStudents,
                step: 50,
                unitNote: '+₹100 / 50',
                onChanged: (v) => setState(() => _maxStudents = v),
              ),
              _CapStepperRow(
                label: 'Max Seats / Desks',
                value: _maxSeats,
                step: 50,
                unitNote: '+₹50 / 50',
                onChanged: (v) => setState(() => _maxSeats = v),
              ),
              _CapStepperRow(
                label: 'Max Branches',
                value: _maxBranches,
                step: 1,
                unitNote: '+₹400 / branch',
                onChanged: (v) => setState(() => _maxBranches = v),
              ),
              _CapStepperRow(
                label: 'Max Staff Logins',
                value: _maxStaff,
                step: 2,
                unitNote: '+₹100 / 2 staff',
                onChanged: (v) => setState(() => _maxStaff = v),
              ),
              const SizedBox(height: 12),

              // 3. Feature Add-Ons
              Text('3. Feature Modules (A-la-Carte)', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              ...SaasAddonFeature.catalog.map((addon) {
                final enabled = _features[addon.key] ?? false;
                final included = _basePack.includedFeatures[addon.key] ?? false;
                return SwitchListTile.adaptive(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(addon.title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                  subtitle: Text(
                    included ? 'Included in Base Pack (₹0)' : '+${inr.format(addon.monthlyPrice)} / month',
                    style: TextStyle(fontSize: 12, color: included ? Colors.green.shade700 : null),
                  ),
                  value: enabled,
                  onChanged: (val) => setState(() => _features[addon.key] = val),
                );
              }),
              const SizedBox(height: 12),

              // 4. Billing Cycle
              Text('4. Billing Cycle & Auto-Discount', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  (1, '1 Month'),
                  (3, '3 Months (5% off)'),
                  (6, '6 Months (10% off)'),
                  (12, '12 Months (20% off)'),
                ].map((c) {
                  return ChoiceChip(
                    selected: _cycleMonths == c.$1,
                    label: Text(c.$2),
                    onSelected: (_) => setState(() => _cycleMonths = c.$1),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // 5. Super Admin Discount Engine
              Text('5. Super Admin Discount & Tax', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  (SaasDiscountType.none, 'None'),
                  (SaasDiscountType.percent, '% Off'),
                  (SaasDiscountType.flat, 'Flat ₹ Off'),
                  (SaasDiscountType.override, 'Set Final ₹'),
                  (SaasDiscountType.founderFree, 'Founder ₹0'),
                ].map((d) {
                  return ChoiceChip(
                    selected: _discountType == d.$1,
                    label: Text(d.$2),
                    onSelected: (_) => setState(() => _discountType = d.$1),
                  );
                }).toList(),
              ),
              if (_discountType != SaasDiscountType.none && _discountType != SaasDiscountType.founderFree) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: _discountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    isDense: true,
                    border: const OutlineInputBorder(),
                    labelText: _discountType == SaasDiscountType.percent
                        ? 'Discount % (0–100)'
                        : _discountType == SaasDiscountType.flat
                            ? 'Flat Discount (₹)'
                            : 'Final Payable Override (₹)',
                  ),
                ),
              ],
              const SizedBox(height: 10),
              TextField(
                controller: _dealNoteCtrl,
                decoration: const InputDecoration(
                  isDense: true,
                  border: OutlineInputBorder(),
                  labelText: 'Deal / Discount Reason (optional)',
                  hintText: 'e.g. Launch Offer - Sangli',
                ),
              ),
              SwitchListTile.adaptive(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: const Text('Include 18% GST', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                value: _applyGst,
                onChanged: (v) => setState(() => _applyGst = v),
              ),
              const SizedBox(height: 8),

              // Live Auto-Calculator Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Live Auto-Calculator', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    _calcRow('Base Pack / mo', inr.format(calc.monthlyBase)),
                    _calcRow('Capacity Add-Ons / mo', '+${inr.format(calc.monthlyCapacityAddons)}'),
                    _calcRow('Feature Add-Ons / mo', '+${inr.format(calc.monthlyFeatureAddons)}'),
                    _calcRow('Cycle Gross (${calc.cycleMonths} mo)', inr.format(calc.cycleGross)),
                    if (calc.cycleDiscountAmount > 0)
                      _calcRow('Cycle Auto-Discount (${calc.cycleDiscountPercent.toInt()}%)', '-${inr.format(calc.cycleDiscountAmount)}', color: Colors.green.shade700),
                    if (calc.manualDiscountAmount > 0)
                      _calcRow('Super Admin Discount', '-${inr.format(calc.manualDiscountAmount)}', color: Colors.green.shade700),
                    if (calc.gstAmount > 0) _calcRow('GST (18%)', '+${inr.format(calc.gstAmount)}'),
                    const Divider(),
                    _calcRow('Final Payable Total', inr.format(calc.finalPayable), bold: true),
                    _calcRow('Effective ₹ / month', inr.format(calc.effectiveMonthly)),
                    if (calc.perStudentMonthly != null)
                      _calcRow('Cost / Student / mo', '₹${calc.perStudentMonthly!.toStringAsFixed(2)}'),
                  ],
                ),
              ),
              if (_errorMsg != null) ...[
                const SizedBox(height: 10),
                Text(_errorMsg!, style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.w600)),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isSaving ? null : () => _saveAsPreset(calc),
                      icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                      label: const Text('Save Preset'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _isSaving ? null : () => _applyToLibrary(calc),
                      icon: _isSaving
                          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.check_circle_outline_rounded, size: 18),
                      label: const Text('Confirm & Apply Pack'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _calcRow(String label, String value, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: bold ? 14 : 12.5,
                fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 15 : 12.5,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _CapStepperRow extends StatelessWidget {
  final String label;
  final int value;
  final int step;
  final String unitNote;
  final ValueChanged<int> onChanged;

  const _CapStepperRow({
    required this.label,
    required this.value,
    required this.step,
    required this.unitNote,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isUnlimited = value <= 0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                Text(unitNote, style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          FilterChip(
            label: const Text('∞', style: TextStyle(fontWeight: FontWeight.bold)),
            selected: isUnlimited,
            onSelected: (sel) => onChanged(sel ? 0 : step),
          ),
          const SizedBox(width: 6),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline_rounded, size: 20),
            onPressed: isUnlimited ? null : () => onChanged((value - step).clamp(step, 50000)),
          ),
          SizedBox(
            width: 46,
            child: Text(
              isUnlimited ? '∞' : '$value',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded, size: 20),
            onPressed: () => onChanged(isUnlimited ? step : value + step),
          ),
        ],
      ),
    );
  }
}
