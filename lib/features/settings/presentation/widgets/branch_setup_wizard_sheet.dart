import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/widgets/confirm_action_dialog.dart';
import 'package:study_library/models/library_model.dart';

class BranchSetupWizardSheet extends ConsumerStatefulWidget {
  final LibraryModel? activeLib;
  const BranchSetupWizardSheet({super.key, required this.activeLib});

  static Future<void> show(BuildContext context, LibraryModel? activeLib) {
    if (TenantConfig.isDemoMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Creating new branches is disabled in the public demo.'),
          backgroundColor: Colors.orange,
        ),
      );
      return Future.value();
    }
    return showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => BranchSetupWizardSheet(activeLib: activeLib),
    );
  }

  @override
  ConsumerState<BranchSetupWizardSheet> createState() => _BranchSetupWizardSheetState();
}

class _BranchSetupWizardSheetState extends ConsumerState<BranchSetupWizardSheet> {
  int _step = 0;
  bool _saving = false;
  String? _errorMsg;

  late final TextEditingController _nameCtrl;
  late final TextEditingController _joinCodeCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _hoursCtrl;
  late final TextEditingController _upiCtrl;
  late final TextEditingController _sectionNameCtrl;
  late final TextEditingController _memberPrefixCtrl;
  late final TextEditingController _receiptPrefixCtrl;

  bool _createInitialSection = true;
  int _rows = 4;
  int _cols = 5;
  String _numberingFormat = 'numeric';
  bool _seedStarterPlans = true;
  bool _cloneSettings = true;

  @override
  void initState() {
    super.initState();
    final lib = widget.activeLib;
    final suffix = (DateTime.now().millisecondsSinceEpoch % 900 + 100).toString();
    _nameCtrl = TextEditingController();
    _joinCodeCtrl = TextEditingController(text: 'BR$suffix');
    _addressCtrl = TextEditingController(text: lib?.address ?? '');
    _phoneCtrl = TextEditingController(text: lib?.contact ?? '');
    _hoursCtrl = TextEditingController(text: lib?.operatingHours ?? '6:00 AM - 11:00 PM');
    _upiCtrl = TextEditingController(text: lib?.upiId ?? '');
    _sectionNameCtrl = TextEditingController(text: 'Main Study Hall');
    _memberPrefixCtrl = TextEditingController(text: 'BR');
    _receiptPrefixCtrl = TextEditingController(text: 'REC-BR');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _joinCodeCtrl.dispose();
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    _hoursCtrl.dispose();
    _upiCtrl.dispose();
    _sectionNameCtrl.dispose();
    _memberPrefixCtrl.dispose();
    _receiptPrefixCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (TenantConfig.isDemoMode) {
      setState(() => _errorMsg = 'Creating new branches is disabled in the public demo.');
      return;
    }
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() {
        _step = 0;
        _errorMsg = 'Branch Name is required.';
      });
      return;
    }
    final joinCode = _joinCodeCtrl.text.trim().isNotEmpty
        ? _joinCodeCtrl.text.trim().toUpperCase()
        : 'BR${DateTime.now().millisecondsSinceEpoch % 100000}';

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Enforce Super Admin Multi-Branch feature flag & maxBranches quota
    final activeLib = widget.activeLib ?? ref.read(currentLibraryProvider).value;
    if (activeLib != null && !activeLib.isGrandfathered) {
      if (!activeLib.isFeatureEnabled('enableMultiBranch')) {
        setState(() {
          _errorMsg = 'Multi-Branch is disabled on your current plan. Contact Super Admin to upgrade.';
        });
        return;
      }
      final existingBranches = ref.read(ownedBranchesProvider).value?.length ?? 1;
      final branchGate = SaasQuotaGuard.checkWriteAllowed(
        license: ref.read(saasLicenseProvider),
        lib: activeLib,
        currentBranches: existingBranches,
      );
      if (branchGate != null) {
        setState(() => _errorMsg = branchGate);
        return;
      }
      if (_createInitialSection && activeLib.maxSeats > 0) {
        final desiredSeats = _rows * _cols;
        if (desiredSeats > activeLib.maxSeats) {
          setState(() {
            _step = 1;
            _errorMsg =
                'Initial grid ($desiredSeats desks) exceeds your plan limit of ${activeLib.maxSeats} desks. Reduce rows/cols or disable initial desks.';
          });
          return;
        }
      }
    }

    final messenger = ScaffoldMessenger.of(context);
    final seatCount = _createInitialSection ? (_rows * _cols) : 0;
    final ok = await ConfirmActionDialog.show(
      context,
      title: 'Create New Branch?',
      message:
          'Branch: $name\nInitial Section: ${_createInitialSection ? '${_sectionNameCtrl.text.trim()} ($seatCount seats)' : 'None'}\nStarter Plans: ${_seedStarterPlans ? 'Yes (1m/3m/6m)' : 'No'}\nClone Policies & Templates: ${_cloneSettings ? 'Yes' : 'No'}',
      confirmLabel: 'Create Branch',
    );
    if (!ok) return;

    setState(() {
      _saving = true;
      _errorMsg = null;
    });
    try {
      final db = FirebaseFirestore.instance;
      final existingCode = await db
          .collection('libraries')
          .where('joinCode', isEqualTo: joinCode)
          .limit(1)
          .get();
      if (existingCode.docs.isNotEmpty) {
        setState(() {
          _saving = false;
          _step = 0;
          _errorMsg = 'Join code "$joinCode" is already taken. Choose another.';
        });
        return;
      }

      final docRef = db.collection('libraries').doc();
      final branchId = docRef.id;
      final activeLib = widget.activeLib;
      final slug = name
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
          .replaceAll(RegExp(r'^_+|_+$'), '');

      final batch = db.batch();
      batch.set(docRef, {
        'id': branchId,
        'name': name,
        'address': _addressCtrl.text.trim(),
        'contact': _phoneCtrl.text.trim(),
        'phone': _phoneCtrl.text.trim(),
        'email': user.email ?? '',
        'ownerId': user.uid,
        'joinCode': joinCode,
        'slug': slug.isNotEmpty ? slug : branchId,
        'operatingHours': _hoursCtrl.text.trim(),
        if (_upiCtrl.text.trim().isNotEmpty) 'upiId': _upiCtrl.text.trim(),
        'membershipPrefix': _memberPrefixCtrl.text.trim().isEmpty ? 'BR' : _memberPrefixCtrl.text.trim().toUpperCase(),
        'seatNumberingFormat': _numberingFormat,
        'saasPlan': activeLib?.saasPlan ?? 'pro',
        'subscriptionStatus': activeLib?.subscriptionStatus ?? 'active',
        'maxSeats': activeLib?.maxSeats ?? 50,
        'maxStudents': activeLib?.maxStudents ?? 50,
        'maxStaff': activeLib?.maxStaff ?? 2,
        'maxBranches': activeLib?.maxBranches ?? 2,
        if (_cloneSettings && activeLib != null) ...{
          'facilities': activeLib.facilities,
          'templateLanguage': activeLib.templateLanguage,
          'whatsappTemplates': activeLib.whatsappTemplates,
          'rulesText': activeLib.rulesText,
        },
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Initialize receipt counter & receipt prefix
      final recPrefix = _receiptPrefixCtrl.text.trim().isEmpty ? 'REC-BR' : _receiptPrefixCtrl.text.trim().toUpperCase();
      batch.set(docRef.collection('metadata').doc('receiptCounter'), {'lastNumber': 0});
      batch.set(docRef.collection('settings').doc('receipt_template'), {
        'prefix': recPrefix,
        'resetOnFinancialYear': true,
      }, SetOptions(merge: true));

      // Optional initial Section & Seats
      if (_createInitialSection) {
        final secRef = docRef.collection('sections').doc();
        final secName = _sectionNameCtrl.text.trim().isEmpty ? 'Main Hall' : _sectionNameCtrl.text.trim();
        batch.set(secRef, {
          'id': secRef.id,
          'libraryId': branchId,
          'name': secName,
          'rows': _rows,
          'cols': _cols,
          'createdAt': FieldValue.serverTimestamp(),
        });
        int num = 1;
        for (int r = 0; r < _rows; r++) {
          for (int c = 0; c < _cols; c++) {
            final label = _numberingFormat == 'rowCol'
                ? '${String.fromCharCode(65 + r)}${c + 1}'
                : '$num';
            final seatId = '${branchId}_r${r}_c$c';
            batch.set(secRef.collection('seats').doc(seatId), {
              'id': seatId,
              'sectionId': secRef.id,
              'libraryId': branchId,
              'label': label,
              'row': r,
              'col': c,
              'status': 'available',
              'createdAt': FieldValue.serverTimestamp(),
            });
            num++;
          }
        }
      }

      // Optional Starter Plans (using proper duration + durationUnit schema)
      if (_seedStarterPlans) {
        final nowIso = DateTime.now().toIso8601String();
        final plansCol = docRef.collection('plans');
        batch.set(plansCol.doc('1m'), {
          'id': '1m',
          'libraryId': branchId,
          'name': 'Monthly Full-Day',
          'duration': 1,
          'durationUnit': 'months',
          'price': 1000,
          'gracePeriodDays': 5,
          'displayOrder': 1,
          'isActive': true,
          'createdAt': nowIso,
        });
        batch.set(plansCol.doc('3m'), {
          'id': '3m',
          'libraryId': branchId,
          'name': 'Quarterly Pass',
          'duration': 3,
          'durationUnit': 'months',
          'price': 2700,
          'gracePeriodDays': 5,
          'displayOrder': 2,
          'isActive': true,
          'createdAt': nowIso,
        });
        batch.set(plansCol.doc('6m'), {
          'id': '6m',
          'libraryId': branchId,
          'name': 'Half-Yearly Pass',
          'duration': 6,
          'durationUnit': 'months',
          'price': 5100,
          'gracePeriodDays': 5,
          'displayOrder': 3,
          'isActive': true,
          'createdAt': nowIso,
        });
      }

      await batch.commit();

      // Clone settings subdocs if requested
      if (_cloneSettings && activeLib != null && activeLib.id.isNotEmpty) {
        const docIds = ['grace_period', 'communications', 'id_card_template', 'form_customizer', 'payment_methods'];
        final snaps = await Future.wait(
          docIds.map((id) => db.collection('libraries').doc(activeLib.id).collection('settings').doc(id).get()),
        );
        final cloneBatch = db.batch();
        bool hasAny = false;
        for (int i = 0; i < docIds.length; i++) {
          if (snaps[i].exists && snaps[i].data() != null) {
            cloneBatch.set(docRef.collection('settings').doc(docIds[i]), snaps[i].data()!, SetOptions(merge: true));
            hasAny = true;
          }
        }
        if (hasAny) await cloneBatch.commit();
      }

      ref.read(currentLibraryIdProvider.notifier).set(branchId);
      if (mounted) Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text('Branch "$name" created & activated!'),
          backgroundColor: const Color(0xFF0D9488),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorMsg = 'Failed to create branch: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: EdgeInsets.fromLTRB(18, 14, 18, 20 + MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'New Branch Setup Wizard (${_step + 1}/3)',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: _saving ? null : () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                LinearProgressIndicator(value: (_step + 1) / 3),
                const SizedBox(height: 14),
                if (_step == 0) ...[
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Branch Name *', border: OutlineInputBorder(), isDense: true),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _addressCtrl,
                    decoration: const InputDecoration(labelText: 'Branch Address', border: OutlineInputBorder(), isDense: true),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _phoneCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(labelText: 'Helpline Phone', border: OutlineInputBorder(), isDense: true),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _hoursCtrl,
                          decoration: const InputDecoration(labelText: 'Operating Hours', border: OutlineInputBorder(), isDense: true),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _upiCtrl,
                    decoration: const InputDecoration(labelText: 'Branch UPI ID (optional)', border: OutlineInputBorder(), isDense: true),
                  ),
                ] else if (_step == 1) ...[
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Create Initial Hall & Desks', style: TextStyle(fontWeight: FontWeight.w600)),
                    value: _createInitialSection,
                    onChanged: (v) => setState(() => _createInitialSection = v),
                  ),
                  if (_createInitialSection) ...[
                    TextField(
                      controller: _sectionNameCtrl,
                      decoration: const InputDecoration(labelText: 'Section Name', border: OutlineInputBorder(), isDense: true),
                    ),
                    const SizedBox(height: 10),
                    Text('Grid Size: $_rows rows × $_cols cols = ${_rows * _cols} Desks', style: const TextStyle(fontWeight: FontWeight.w600)),
                    Row(
                      children: [
                        const Text('Rows: '),
                        Expanded(
                          child: Slider(
                            value: _rows.toDouble(),
                            min: 2,
                            max: 12,
                            divisions: 10,
                            onChanged: (v) => setState(() => _rows = v.toInt()),
                          ),
                        ),
                        const Text('Cols: '),
                        Expanded(
                          child: Slider(
                            value: _cols.toDouble(),
                            min: 2,
                            max: 12,
                            divisions: 10,
                            onChanged: (v) => setState(() => _cols = v.toInt()),
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Numeric (1, 2, 3...)'),
                          selected: _numberingFormat == 'numeric',
                          onSelected: (_) => setState(() => _numberingFormat = 'numeric'),
                        ),
                        ChoiceChip(
                          label: const Text('Row-Col (A1, A2...)'),
                          selected: _numberingFormat == 'rowCol',
                          onSelected: (_) => setState(() => _numberingFormat = 'rowCol'),
                        ),
                      ],
                    ),
                  ],
                ] else ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _memberPrefixCtrl,
                          textCapitalization: TextCapitalization.characters,
                          decoration: const InputDecoration(labelText: 'Member ID Prefix', border: OutlineInputBorder(), isDense: true),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _receiptPrefixCtrl,
                          textCapitalization: TextCapitalization.characters,
                          decoration: const InputDecoration(labelText: 'Receipt Prefix', border: OutlineInputBorder(), isDense: true),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Seed Starter Plans (1m / 3m / 6m)', style: TextStyle(fontWeight: FontWeight.w600)),
                    value: _seedStarterPlans,
                    onChanged: (v) => setState(() => _seedStarterPlans = v),
                  ),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Clone Policies, ID Pass & WhatsApp Templates', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Copies settings from your current active branch'),
                    value: _cloneSettings,
                    onChanged: (v) => setState(() => _cloneSettings = v),
                  ),
                ],
                if (_errorMsg != null) ...[
                  const SizedBox(height: 10),
                  Text(_errorMsg!, style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.w600)),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (_step > 0)
                      OutlinedButton(
                        onPressed: _saving ? null : () => setState(() => _step--),
                        child: const Text('Back'),
                      ),
                    const Spacer(),
                    if (_step < 2)
                      FilledButton(
                        onPressed: () {
                          if (_step == 0 && _nameCtrl.text.trim().isEmpty) {
                            setState(() => _errorMsg = 'Please enter a Branch Name to continue.');
                            return;
                          }
                          final activeLib = widget.activeLib ?? ref.read(currentLibraryProvider).value;
                          if (_step == 1 &&
                              _createInitialSection &&
                              activeLib != null &&
                              !activeLib.isGrandfathered &&
                              activeLib.maxSeats > 0 &&
                              (_rows * _cols) > activeLib.maxSeats) {
                            setState(() {
                              _errorMsg =
                                  'Initial grid (${_rows * _cols} desks) exceeds your plan limit of ${activeLib.maxSeats} desks.';
                            });
                            return;
                          }
                          setState(() {
                            _errorMsg = null;
                            _step++;
                          });
                        },
                        child: const Text('Next'),
                      )
                    else
                      FilledButton.icon(
                        onPressed: _saving ? null : _submit,
                        icon: _saving
                            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.check_rounded),
                        label: const Text('Create & Activate Branch'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
