import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/utils/error_formatter.dart';

/// Admin-configurable DPDP Act 2023 ID photo retention & auto-purge panel.
///
/// Stores `libraries/{libraryId}/settings/privacy` with:
/// - `idPhotoRetentionDays`: `0` (Keep while active), `7`, `30`, or `90`
/// - `purgeOnArchive`: `bool` (auto-clear raw ID photos once student is archived/expired)
///
/// Executed automatically by the nightly `scripts/check_expiry.js` maintenance job.
/// Always preserves `kycVerified`, `kycVerifiedAt`, `govIdType`, and masked `govIdNumber`.
class IdRetentionPolicyPanel extends ConsumerStatefulWidget {
  const IdRetentionPolicyPanel({super.key});

  @override
  ConsumerState<IdRetentionPolicyPanel> createState() =>
      _IdRetentionPolicyPanelState();
}

class _IdRetentionPolicyPanelState
    extends ConsumerState<IdRetentionPolicyPanel> {
  int _retentionDays = 30;
  bool _purgeOnArchive = true;
  bool _loading = true;
  bool _saving = false;

  static const _options = <(int, String, String)>[
    (7, '7 Days (Recommended)', 'Auto-delete raw ID photos 7 days after KYC verification. Keeps Verified badge & last 4 digits.'),
    (30, '30 Days', 'Keep private ID photos for 30 days after verification, then auto-purge.'),
    (90, '90 Days', 'Retain private ID photos for 90 days for local audit/security needs, then auto-purge.'),
    (0, 'Keep While Active', 'Retain masked/private ID photos until student leaves or is archived.'),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final libId = ref.read(currentLibraryIdProvider) ?? '';
    if (libId.isEmpty) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libId)
          .collection('settings')
          .doc('privacy')
          .get()
          .timeout(const Duration(seconds: 8));
      final data = doc.data();
      if (mounted && data != null) {
        final days = data['idPhotoRetentionDays'];
        setState(() {
          _retentionDays = days is int ? days : 30;
          _purgeOnArchive = data['purgeOnArchive'] != false;
        });
      }
    } catch (_) {
      // Fallback gracefully to safe defaults
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final libId = ref.read(currentLibraryIdProvider) ?? '';
    if (libId.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libId)
          .collection('settings')
          .doc('privacy')
          .set({
        'idPhotoRetentionDays': _retentionDays,
        'purgeOnArchive': _purgeOnArchive,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)).timeout(const Duration(seconds: 12));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ID Photo Retention & Auto-Purge policy saved ✓'),
            backgroundColor: Color(0xFF15803D),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'settings');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        80 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        Card(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: const Padding(
            padding: EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, size: 22),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'DPDP Act 2023 & UIDAI Safety: Only the last 4 digits (XXXX-XXXX-1234) and Verified status are kept permanently. Raw ID photos are stored privately and automatically purged by the nightly maintenance job per your rule below.',
                    style: TextStyle(fontSize: 12.5, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Raw ID Photo Auto-Purge Schedule',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        RadioGroup<int>(
          groupValue: _retentionDays,
          onChanged: (v) {
            if (v != null) setState(() => _retentionDays = v);
          },
          child: Column(
            children: _options.map((opt) {
              final selected = _retentionDays == opt.$1;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: RadioListTile<int>(
                  value: opt.$1,
                  title: Text(opt.$2, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(opt.$3, style: const TextStyle(fontSize: 12)),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: SwitchListTile(
            title: const Text(
              'Auto-purge ID photos when student is archived',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              'Immediately marks archived/exited student ID images for removal during nightly cleanup.',
              style: TextStyle(fontSize: 12),
            ),
            value: _purgeOnArchive,
            onChanged: (v) => setState(() => _purgeOnArchive = v),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: _saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.save_rounded, size: 18),
            label: Text(_saving ? 'Saving...' : 'Save Privacy Policy'),
          ),
        ),
      ],
    );
  }
}
