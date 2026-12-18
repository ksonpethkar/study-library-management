import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/services/saas_license_service.dart';
import 'package:study_library/core/widgets/confirm_action_dialog.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';
import 'package:study_library/features/super_admin/data/saas_package_models.dart';
import 'package:study_library/features/super_admin/presentation/widgets/package_maker_sheet.dart';
import 'package:study_library/models/library_model.dart';

class SuperAdminConsoleScreen extends StatefulWidget {
  const SuperAdminConsoleScreen({super.key});

  @override
  State<SuperAdminConsoleScreen> createState() => _SuperAdminConsoleScreenState();
}

class _SuperAdminConsoleScreenState extends State<SuperAdminConsoleScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _searchCtrl = TextEditingController();
  String _statusFilter = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _quickExtend(LibraryModel lib, int days) async {
    final messenger = ScaffoldMessenger.of(context);
    final baseDate = (lib.nextDueDate ?? lib.trialEndsAt ?? DateTime.now());
    final anchor = baseDate.isAfter(DateTime.now()) ? baseDate : DateTime.now();
    final newDue = anchor.add(Duration(days: days));

    final ok = await ConfirmActionDialog.show(
      context,
      title: 'Extend Subscription +$days Days?',
      message: 'Extend "${lib.name}" due date by $days days and set status to Active?',
      beforeLabel: lib.subscriptionStatus.toUpperCase(),
      afterLabel: 'ACTIVE (+$days days)',
      confirmLabel: 'Extend +${days}d',
    );
    if (!ok) return;

    try {
      final db = FirebaseFirestore.instance;
      final adminEmail = FirebaseAuth.instance.currentUser?.email ?? 'super_admin';
      await db.collection('libraries').doc(lib.id).update({
        'subscriptionStatus': 'active',
        'nextDueDate': newDue.toIso8601String(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await db.collection('saas_audit_log').add({
        'action': 'quick_extend_$days',
        'libraryId': lib.id,
        'libraryName': lib.name,
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text('Extended "${lib.name}" by $days days'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _toggleSuspend(LibraryModel lib) async {
    final messenger = ScaffoldMessenger.of(context);
    final isSuspended = lib.subscriptionStatus.toLowerCase() == 'suspended';
    final ok = isSuspended
        ? await ConfirmActionDialog.show(
            context,
            title: 'Reactivate Tenant?',
            message: 'Restore full read/write access for "${lib.name}"?',
            beforeLabel: 'SUSPENDED',
            afterLabel: 'ACTIVE',
            confirmLabel: 'Reactivate',
          )
        : await TypedConfirmDialog.show(
            context,
            title: 'Suspend Tenant?',
            message:
                'Suspending "${lib.name}" puts Admin into Read-Only mode and pauses Student Portal writes.',
            keyword: 'SUSPEND',
            confirmLabel: 'Suspend Tenant',
          );
    if (!ok) return;

    try {
      final nextStatus = isSuspended ? 'active' : 'suspended';
      final db = FirebaseFirestore.instance;
      final adminEmail = FirebaseAuth.instance.currentUser?.email ?? 'super_admin';
      await db.collection('libraries').doc(lib.id).update({
        'subscriptionStatus': nextStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await db.collection('saas_audit_log').add({
        'action': isSuspended ? 'reactivate_tenant' : 'suspend_tenant',
        'libraryId': lib.id,
        'libraryName': lib.name,
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text('${lib.name} → ${nextStatus.toUpperCase()}'),
          backgroundColor: isSuspended ? Colors.green.shade700 : Colors.orange.shade800,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _forceLogout(LibraryModel lib) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await TypedConfirmDialog.show(
      context,
      title: 'Force Logout All Devices?',
      message: 'Every Admin, Staff, and Student signed into "${lib.name}" will be signed out.',
      keyword: 'LOGOUT',
      confirmLabel: 'Force Logout',
    );
    if (!ok) return;

    try {
      final db = FirebaseFirestore.instance;
      final adminEmail = FirebaseAuth.instance.currentUser?.email ?? 'super_admin';
      await db.collection('libraries').doc(lib.id).update({
        'forceLogoutAt': DateTime.now().toIso8601String(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await db.collection('saas_audit_log').add({
        'action': 'force_logout',
        'libraryId': lib.id,
        'libraryName': lib.name,
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
      messenger.showSnackBar(
        SnackBar(
          content: Text('Force logout triggered for "${lib.name}"'),
          backgroundColor: Colors.orange.shade800,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _resolveUtr(LibraryModel lib, {required bool approve}) async {
    final messenger = ScaffoldMessenger.of(context);
    final utr = lib.pendingRentUtr ?? '';
    final ok = await ConfirmActionDialog.show(
      context,
      title: approve ? 'Approve UTR & Extend 30 Days?' : 'Reject UTR & Suspend?',
      message: 'Library: ${lib.name}\nSubmitted UTR: $utr',
      beforeLabel: 'UTR PENDING ($utr)',
      afterLabel: approve ? 'ACTIVE (+30 days)' : 'SUSPENDED',
      confirmLabel: approve ? 'Approve UTR' : 'Reject & Suspend',
      isDestructive: !approve,
    );
    if (!ok) return;

    try {
      final db = FirebaseFirestore.instance;
      final adminEmail = FirebaseAuth.instance.currentUser?.email ?? 'super_admin';
      final nextDue = DateTime.now().add(const Duration(days: 30));
      final batch = db.batch();
      batch.update(db.collection('libraries').doc(lib.id), {
        'subscriptionStatus': approve ? 'active' : 'suspended',
        if (approve) 'nextDueDate': nextDue.toIso8601String(),
        'pendingRentUtr': FieldValue.delete(),
        'provisionalUnlockUntil': FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      batch.set(db.collection('saas_invoices').doc(), {
        'libraryId': lib.id,
        'libraryName': lib.name,
        'ownerId': lib.ownerId,
        'utr': utr,
        'planCode': lib.saasPlan,
        'status': approve ? 'approved' : 'rejected',
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
      batch.set(db.collection('saas_audit_log').doc(), {
        'action': approve ? 'utr_approved' : 'utr_rejected',
        'libraryId': lib.id,
        'libraryName': lib.name,
        'utr': utr,
        'performedBy': adminEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
      await batch.commit();
      messenger.showSnackBar(
        SnackBar(
          content: Text(approve ? 'Approved UTR for ${lib.name} (+30d)' : 'Rejected UTR & suspended ${lib.name}'),
          backgroundColor: approve ? Colors.green.shade700 : Colors.red.shade700,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (!AdminWhitelistService.isMasterAdmin(user?.email)) {
      return Scaffold(
        appBar: AppBar(title: const Text('Super Admin Console')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline_rounded, size: 56, color: Colors.red),
              const SizedBox(height: 12),
              const Text('Restricted to Master SaaS Administrators', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Super Admin SaaS Console', style: TextStyle(fontWeight: FontWeight.w800)),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: const [
            Tab(icon: Icon(Icons.apartment_rounded, size: 18), text: 'Tenants'),
            Tab(icon: Icon(Icons.verified_outlined, size: 18), text: 'UTR Queue'),
            Tab(icon: Icon(Icons.layers_outlined, size: 18), text: 'Packs & Logs'),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('libraries').snapshots(),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text('Error loading libraries: ${snap.error}'));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final allLibs = snap.data!.docs
              .map((d) => LibraryModel.fromJson({...d.data(), 'id': d.id}))
              .toList()
            ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

          return TabBarView(
            controller: _tabController,
            children: [
              _buildTenantsTab(allLibs),
              _buildUtrQueueTab(allLibs),
              _buildPacksAndLogsTab(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTenantsTab(List<LibraryModel> allLibs) {
    final query = _searchCtrl.text.trim().toLowerCase();
    final filtered = allLibs.where((lib) {
      final lic = SaasLicenseService.evaluate(lib);
      final matchesFilter = switch (_statusFilter) {
        'active' => lic.level == SaasAccessLevel.active && lib.saasPlan != 'trial',
        'trial' => lib.saasPlan.toLowerCase() == 'trial',
        'expiring' => lic.level == SaasAccessLevel.expiringSoon,
        'grace' => lic.level == SaasAccessLevel.grace,
        'suspended' => lic.level == SaasAccessLevel.suspended,
        'utr' => (lib.pendingRentUtr ?? '').trim().isNotEmpty,
        _ => true,
      };
      final matchesSearch = query.isEmpty ||
          lib.name.toLowerCase().contains(query) ||
          lib.joinCode.toLowerCase().contains(query) ||
          lib.email.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: TextField(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon: const Icon(Icons.search_rounded),
              hintText: 'Search library name, join code, or owner email...',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              ('all', 'All (${allLibs.length})'),
              ('active', 'Active'),
              ('trial', 'Trial'),
              ('expiring', 'Expiring'),
              ('grace', 'Grace'),
              ('suspended', 'Suspended'),
              ('utr', 'UTR Pending'),
            ].map((chip) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  selected: _statusFilter == chip.$1,
                  label: Text(chip.$2),
                  onSelected: (_) => setState(() => _statusFilter = chip.$1),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: filtered.length,
            itemBuilder: (_, i) => _buildTenantCard(filtered[i]),
          ),
        ),
      ],
    );
  }

  Widget _buildTenantCard(LibraryModel lib) {
    final lic = SaasLicenseService.evaluate(lib);
    final isSuspended = lic.level == SaasAccessLevel.suspended;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lib.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                      Text(
                        '${lib.joinCode.isNotEmpty ? 'Code: ${lib.joinCode} • ' : ''}${lib.email}',
                        style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(
                    lib.isGrandfathered ? 'FOUNDER' : '${lib.saasPlan.toUpperCase()} • ${lic.level.name.toUpperCase()}',
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                  backgroundColor: isSuspended
                      ? Colors.red.shade50
                      : lib.isGrandfathered
                          ? Colors.amber.shade50
                          : Colors.teal.shade50,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              SaasPackageCalculator.summarizeLibraryPack(lib),
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            if ((lib.pendingRentUtr ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                'Pending UTR: ${lib.pendingRentUtr}',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.orange.shade800),
              ),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () => PackageMakerSheet.show(context, lib),
                  icon: const Icon(Icons.tune_rounded, size: 16),
                  label: const Text('Custom Plan Builder'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _quickExtend(lib, 30),
                  icon: const Icon(Icons.add_alarm_rounded, size: 16),
                  label: const Text('+30d'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _toggleSuspend(lib),
                  icon: Icon(isSuspended ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 16),
                  label: Text(isSuspended ? 'Activate' : 'Suspend'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _forceLogout(lib),
                  icon: const Icon(Icons.logout_rounded, size: 16),
                  label: const Text('Force Logout'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUtrQueueTab(List<LibraryModel> allLibs) {
    final pending = allLibs.where((l) => (l.pendingRentUtr ?? '').trim().isNotEmpty).toList();
    if (pending.isEmpty) {
      return const Center(
        child: Text('No pending UTR verifications right now.', style: TextStyle(fontWeight: FontWeight.w600)),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pending.length,
      itemBuilder: (_, i) {
        final lib = pending[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lib.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 4),
                Text('UTR: ${lib.pendingRentUtr}', style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('Current Plan: ${lib.saasPlan.toUpperCase()}', style: const TextStyle(fontSize: 12.5)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _resolveUtr(lib, approve: true),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text('Approve (+30d)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _resolveUtr(lib, approve: false),
                      icon: const Icon(Icons.close_rounded, size: 18, color: Colors.red),
                      label: const Text('Reject & Suspend', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPacksAndLogsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Saved Custom Pack Presets', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
        const SizedBox(height: 8),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('saas_catalog_packs')
              .orderBy('createdAt', descending: true)
              .limit(20)
              .snapshots(),
          builder: (_, snap) {
            final docs = snap.data?.docs ?? const [];
            if (docs.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('No custom presets saved yet. Save one inside Custom Plan Builder.'),
              );
            }
            return Column(
              children: docs.map((d) {
                final data = d.data();
                return Card(
                  child: ListTile(
                    title: Text((data['name'] ?? 'Custom Pack').toString(), style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(
                      'Base: ${data['baseCode']} • Students: ${data['maxStudents']} • Branches: ${data['maxBranches']} • ₹${data['finalPayable']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                      onPressed: () async {
                        final ok = await ConfirmActionDialog.show(
                          context,
                          title: 'Delete Preset?',
                          message: 'Delete preset "${data['name']}"?',
                          isDestructive: true,
                          confirmLabel: 'Delete',
                        );
                        if (ok) {
                          await d.reference.delete();
                        }
                      },
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: 20),
        const Text('Recent Super Admin Audit Trail', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
        const SizedBox(height: 8),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('saas_audit_log')
              .orderBy('createdAt', descending: true)
              .limit(30)
              .snapshots(),
          builder: (_, snap) {
            final docs = snap.data?.docs ?? const [];
            if (docs.isEmpty) {
              return const Text('No Super Admin actions logged yet.');
            }
            return Column(
              children: docs.map((d) {
                final data = d.data();
                return ListTile(
                  dense: true,
                  leading: const Icon(Icons.history_rounded, size: 18),
                  title: Text('${data['action']} — ${data['libraryName'] ?? data['libraryId']}'),
                  subtitle: Text('${data['performedBy'] ?? ''}${data['summary'] != null ? ' • ${data['summary']}' : ''}'),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}
