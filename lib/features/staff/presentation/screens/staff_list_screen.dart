import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/models/staff_model.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/utils/app_validators.dart';
import 'package:study_library/core/error/error_handler.dart';
import 'package:study_library/core/widgets/confirm_action_dialog.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';

class StaffListScreen extends ConsumerStatefulWidget {
  const StaffListScreen({super.key});

  @override
  ConsumerState<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends ConsumerState<StaffListScreen> {
  void _showStaffDialog({StaffModel? existingStaff}) {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController(text: existingStaff?.email ?? '');
    final nameController = TextEditingController(text: existingStaff?.name ?? '');
    StaffRole selectedRole = existingStaff?.role ?? StaffRole.manager;

    bool canManageSeats = existingStaff?.canManageSeats ?? true;
    bool canRecordPayments = existingStaff?.canRecordPayments ?? true;
    bool canManageStudents = existingStaff?.canManageStudents ?? true;
    bool canDeleteStudents = existingStaff?.canDeleteStudents ?? false;
    bool canViewRevenue = existingStaff?.canViewRevenue ?? (selectedRole != StaffRole.operator);
    bool canManageSettings = existingStaff?.canManageSettings ?? (selectedRole == StaffRole.admin);
    bool canManagePlans = existingStaff?.canManagePlans ?? (selectedRole != StaffRole.operator);
    bool canExportData = existingStaff?.canExportData ?? (selectedRole == StaffRole.admin);
    bool canManageRequests = existingStaff?.canManageRequests ?? (selectedRole != StaffRole.operator);
    bool canViewAuditLog = existingStaff?.canViewAuditLog ?? (selectedRole != StaffRole.operator);
    bool canVoidReceipts = existingStaff?.canVoidReceipts ?? (selectedRole == StaffRole.admin || selectedRole == StaffRole.owner);
    bool canEditAdmissionDates = existingStaff?.canEditAdmissionDates ?? (selectedRole == StaffRole.admin || selectedRole == StaffRole.owner || selectedRole == StaffRole.manager);
    bool isActive = existingStaff?.isActive ?? true;
    bool isSaving = false;
    String? modalError;

    showModalBottomSheet(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 16,
            ),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Top Header with Title and Close (✕) Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                existingStaff == null
                                    ? 'Add Staff / Admin Member'
                                    : 'Edit Staff Permissions',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Assign a Google email and configure access permissions.',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey.shade600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 24),
                          tooltip: 'Close',
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name *',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                      textCapitalization: TextCapitalization.words,
                      validator: (v) => AppValidators.name(v, label: 'Staff Member Name'),
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: emailController,
                      enabled: existingStaff == null,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Google Email Address *',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                        hintText: 'admin_or_staff@gmail.com',
                      ),
                      validator: (v) => AppValidators.email(v, required: true, label: 'Email Address'),
                    ),
                    const SizedBox(height: 16),

                    DropdownButtonFormField<StaffRole>(
                      initialValue: selectedRole,
                      decoration: const InputDecoration(
                        labelText: 'Role & Tier',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: StaffRole.admin,
                          child: Text('🛡️ Admin / Co-Owner (Full Library Access)'),
                        ),
                        DropdownMenuItem(
                          value: StaffRole.manager,
                          child: Text('💼 Manager (Operations & Billing)'),
                        ),
                        DropdownMenuItem(
                          value: StaffRole.operator,
                          child: Text('👤 Receptionist / Operator (Front Desk & Seating)'),
                        ),
                        DropdownMenuItem(
                          value: StaffRole.viewer,
                          child: Text('👁️ Auditor / Viewer (Read-Only Financials & Logs)'),
                        ),
                      ],
                      onChanged: (role) {
                        if (role != null) {
                          setModalState(() {
                            selectedRole = role;
                            final preset = StaffModel.defaultForRole(
                              id: '',
                              libraryId: libraryId,
                              userId: '',
                              email: '',
                              name: '',
                              role: role,
                            );
                            canManageSeats = preset.canManageSeats;
                            canRecordPayments = preset.canRecordPayments;
                            canManageStudents = preset.canManageStudents;
                            canDeleteStudents = preset.canDeleteStudents;
                            canViewRevenue = preset.canViewRevenue;
                            canManageSettings = preset.canManageSettings;
                            canManagePlans = preset.canManagePlans;
                            canExportData = preset.canExportData;
                            canManageRequests = preset.canManageRequests;
                            canViewAuditLog = preset.canViewAuditLog;
                            canVoidReceipts = preset.canVoidReceipts;
                            canEditAdmissionDates = preset.canEditAdmissionDates;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'Operational Privileges',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),

                    SwitchListTile(
                      dense: true,
                      title: const Text('Manage Seats & Layout'),
                      subtitle: const Text('Assign desks, vacate seats, change status'),
                      value: canManageSeats,
                      onChanged: (v) => setModalState(() => canManageSeats = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Record Payments & Invoices'),
                      subtitle: const Text('Collect fees, mark payments, issue receipts'),
                      value: canRecordPayments,
                      onChanged: (v) => setModalState(() => canRecordPayments = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Add & Edit Students'),
                      subtitle: const Text('Enroll new admissions, edit profile information'),
                      value: canManageStudents,
                      onChanged: (v) => setModalState(() => canManageStudents = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Delete Students'),
                      subtitle: const Text('Soft delete and permanently remove student records'),
                      value: canDeleteStudents,
                      onChanged: (v) => setModalState(() => canDeleteStudents = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Approve / Reject Admissions'),
                      subtitle: const Text('Review and approve new student online requests'),
                      value: canManageRequests,
                      onChanged: (v) => setModalState(() => canManageRequests = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Manage Membership Plans & Fees'),
                      subtitle: const Text('Create, modify, and price subscription plans'),
                      value: canManagePlans,
                      onChanged: (v) => setModalState(() => canManagePlans = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('View Revenue & Financials'),
                      subtitle: const Text('Access revenue charts, collection analytics'),
                      value: canViewRevenue,
                      onChanged: (v) => setModalState(() => canViewRevenue = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Export Data & Backups'),
                      subtitle: const Text('Download full database backups and CSV reports'),
                      value: canExportData,
                      onChanged: (v) => setModalState(() => canExportData = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('View Security & Audit Trail'),
                      subtitle: const Text('Inspect administrative logs, device logins and changes'),
                      value: canViewAuditLog,
                      onChanged: (v) => setModalState(() => canViewAuditLog = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Void / Refund Receipts'),
                      subtitle: const Text('Cancel issued PDF receipts and reverse payments'),
                      value: canVoidReceipts,
                      onChanged: (v) => setModalState(() => canVoidReceipts = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Edit Admission & Cycle Dates'),
                      subtitle: const Text('Adjust admission date, plan start & expiry overrides'),
                      value: canEditAdmissionDates,
                      onChanged: (v) => setModalState(() => canEditAdmissionDates = v),
                    ),
                    SwitchListTile(
                      dense: true,
                      title: const Text('Manage Library Settings'),
                      subtitle: const Text('Edit library profile, operating hours, and configuration'),
                      value: canManageSettings,
                      onChanged: (v) => setModalState(() => canManageSettings = v),
                    ),
                    const SizedBox(height: 24),

                    // Bottom Buttons: Cancel and Save
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(ctx),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: isSaving
                                ? null
                                : () async {
                                    if (!formKey.currentState!.validate()) return;
                                    final email = emailController.text.trim().toLowerCase();
                                    final name = nameController.text.trim();
                                    final messenger = ScaffoldMessenger.of(context);
                                    final repo = ref.read(staffRepositoryProvider);

                                    if (existingStaff == null) {
                                      final quotaMsg = SaasQuotaGuard.checkWriteAllowed(
                                        license: ref.read(saasLicenseProvider),
                                        lib: ref.read(currentLibraryProvider).value,
                                        currentStaff: ref.read(staffListStreamProvider).value?.length ?? 0,
                                      );
                                      if (quotaMsg != null) {
                                        setModalState(() => modalError = quotaMsg);
                                        return;
                                      }
                                    } else {
                                      final confirmed = await ConfirmActionDialog.show(
                                        ctx,
                                        title: 'Confirm Staff Update',
                                        message: 'Save role and permission changes for $name?',
                                        beforeLabel: '${existingStaff.role.name.toUpperCase()} • ${existingStaff.isActive ? 'Active' : 'Inactive'}',
                                        afterLabel: '${selectedRole.name.toUpperCase()} • ${isActive ? 'Active' : 'Inactive'}',
                                        confirmLabel: 'Save Changes',
                                      );
                                      if (!confirmed) return;
                                    }

                                    setModalState(() {
                                      isSaving = true;
                                      modalError = null;
                                    });

                                    try {
                                      if (existingStaff == null) {
                                        final newStaff = StaffModel(
                                          id: '',
                                          libraryId: libraryId,
                                          userId: '',
                                          email: email,
                                          name: name,
                                          role: selectedRole,
                                          canManageSeats: canManageSeats,
                                          canRecordPayments: canRecordPayments,
                                          canManageStudents: canManageStudents,
                                          canDeleteStudents: canDeleteStudents,
                                          canViewRevenue: canViewRevenue,
                                          canManageSettings: canManageSettings,
                                          canManagePlans: canManagePlans,
                                          canExportData: canExportData,
                                          canManageRequests: canManageRequests,
                                          canViewAuditLog: canViewAuditLog,
                                          canVoidReceipts: canVoidReceipts,
                                          canEditAdmissionDates: canEditAdmissionDates,
                                          isActive: isActive,
                                          createdAt: DateTime.now(),
                                        );
                                        await repo.addStaff(libraryId, newStaff);
                                        AuditLogger().log(
                                          action: AuditAction.created,
                                          entityType: AuditEntity.staff,
                                          libraryId: libraryId,
                                          entityId: newStaff.id,
                                          entityName: newStaff.name,
                                          details: {'email': newStaff.email, 'role': newStaff.role.name},
                                        ).ignore();
                                      } else {
                                        final updated = existingStaff.copyWith(
                                          name: name,
                                          role: selectedRole,
                                          canManageSeats: canManageSeats,
                                          canRecordPayments: canRecordPayments,
                                          canManageStudents: canManageStudents,
                                          canDeleteStudents: canDeleteStudents,
                                          canViewRevenue: canViewRevenue,
                                          canManageSettings: canManageSettings,
                                          canManagePlans: canManagePlans,
                                          canExportData: canExportData,
                                          canManageRequests: canManageRequests,
                                          canViewAuditLog: canViewAuditLog,
                                          canVoidReceipts: canVoidReceipts,
                                          canEditAdmissionDates: canEditAdmissionDates,
                                          isActive: isActive,
                                          updatedAt: DateTime.now(),
                                        );
                                        await repo.updateStaff(libraryId, updated);
                                        AuditLogger().log(
                                          action: AuditAction.updated,
                                          entityType: AuditEntity.staff,
                                          libraryId: libraryId,
                                          entityId: updated.id,
                                          entityName: updated.name,
                                          details: {'email': updated.email, 'role': updated.role.name, 'isActive': updated.isActive},
                                        ).ignore();
                                      }

                                      if (ctx.mounted) Navigator.pop(ctx);
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            existingStaff == null
                                                ? 'Staff member "$name" added & authorized!'
                                                : 'Role & permissions updated for "$name"!',
                                          ),
                                          backgroundColor: Colors.green.shade700,
                                        ),
                                      );
                                    } catch (e) {
                                      setModalState(() {
                                        isSaving = false;
                                        modalError = 'Failed to save staff member: ${ErrorHandler.handleError(e)}';
                                      });
                                    }
                                  },
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: isSaving
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : Text(
                                    existingStaff == null ? 'Save & Authorize' : 'Save Changes',
                                  ),
                          ),
                        ),
                      ],
                    ),
                    if (modalError != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Text(
                          modalError!,
                          style: TextStyle(color: Colors.red.shade800, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                    if (existingStaff != null) ...[
                      const SizedBox(height: 8),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Staff Access Active', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        subtitle: Text(isActive ? 'Can sign in to counter portal' : 'Access paused — cannot sign in', style: const TextStyle(fontSize: 12)),
                        value: isActive,
                        onChanged: (val) => setModalState(() => isActive = val),
                      ),
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmDeleteStaff(StaffModel staff, String libraryId) async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await TypedConfirmDialog.show(
      context,
      title: 'Remove Staff Member?',
      message:
          'Are you sure you want to remove "${staff.name}" (${staff.email})? Their administrative access to this library will be revoked immediately.',
      keyword: 'REMOVE',
      confirmLabel: 'Remove Staff',
    );
    if (!confirmed) return;

    try {
      final repo = ref.read(staffRepositoryProvider);
      await repo.removeStaff(libraryId, staff.id, staff.email, role: staff.role);
      AuditLogger().log(
        action: AuditAction.deleted,
        entityType: AuditEntity.staff,
        libraryId: libraryId,
        entityId: staff.id,
        entityName: staff.name,
        details: {'email': staff.email, 'role': staff.role.name},
      ).ignore();
      messenger.showSnackBar(
        SnackBar(
          content: Text('Removed ${staff.name} from staff'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text('Failed to remove staff: ${ErrorHandler.handleError(e)}'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  Future<void> _toggleStaffActive(StaffModel staff, String libraryId) async {
    final nextActive = !staff.isActive;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context,
      title: nextActive ? 'Activate Staff Access?' : 'Pause Staff Access?',
      message: nextActive
          ? 'Restore counter access for ${staff.name} (${staff.email})?'
          : 'Pause counter access for ${staff.name}? They will not be able to sign in until reactivated.',
      beforeLabel: staff.isActive ? 'Active' : 'Paused',
      afterLabel: nextActive ? 'Active' : 'Paused',
      confirmLabel: nextActive ? 'Activate' : 'Pause Access',
      isDestructive: !nextActive,
    );
    if (!confirmed) return;

    try {
      final repo = ref.read(staffRepositoryProvider);
      await repo.updateStaff(
        libraryId,
        staff.copyWith(isActive: nextActive, updatedAt: DateTime.now()),
      );
      messenger.showSnackBar(
        SnackBar(
          content: Text(nextActive ? '${staff.name} activated' : '${staff.name} paused'),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text('Failed to update status: ${ErrorHandler.handleError(e)}'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final library = ref.watch(currentLibraryProvider).value;
    final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
    final staffAsync = ref.watch(staffListStreamProvider);
    final currentUser = FirebaseAuth.instance.currentUser;
    final currentEmail = currentUser?.email?.trim().toLowerCase() ?? '';
    final libEmail = library?.email.trim().toLowerCase() ?? '';
    final activeStaff = ref.watch(currentUserStaffProvider).value;
    final isOwner = currentUser != null &&
        ((library != null && library.ownerId == currentUser.uid) ||
            (libEmail.isNotEmpty && currentEmail == libEmail) ||
            AdminWhitelistService.isMasterAdmin(currentEmail) ||
            (library == null || library.ownerId.isEmpty));
    final canManageStaff = isOwner || (activeStaff?.canManageSettings ?? false);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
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
            onPressed: () => context.canPop() ? context.pop() : context.go(Routes.adminHome),
          ),
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(AppLocalizations.of(context)?.staffAdminAccessTitle ?? 'Staff & Admin Access'),
          ),
        ),
      floatingActionButton: canManageStaff
          ? FloatingActionButton.extended(
              onPressed: () => _showStaffDialog(),
              icon: const Icon(Icons.person_add_rounded),
              label: const Text('Add Member'),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(staffListStreamProvider);
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.admin_panel_settings_rounded, color: theme.colorScheme.primary, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Delegate library operations to co-owners, admins, managers, and front-desk staff with granular role-based permissions.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Owner Card
            Text(
              'Primary Library Owner',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFFEF3C7),
                      radius: 20,
                      child: Icon(Icons.star_rounded, color: Color(0xFFD97706), size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (currentUser?.uid == library?.ownerId &&
                                    (currentUser?.displayName?.trim().isNotEmpty == true))
                                ? currentUser!.displayName!.trim()
                                : (library?.name.isNotEmpty == true ? '${library!.name} Owner' : 'Library Owner'),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            (currentUser?.uid == library?.ownerId &&
                                    (currentUser?.email?.trim().isNotEmpty == true))
                                ? currentUser!.email!.trim()
                                : (library?.email.trim().isNotEmpty == true
                                    ? library!.email.trim()
                                    : (currentUser?.email ?? 'Owner account')),
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFF59E0B)),
                      ),
                      child: const Text(
                        '👑 OWNER',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFB45309),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Staff & Admin List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Authorized Administrators & Staff',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (staffAsync.value != null)
                  Text(
                    '${staffAsync.value!.where((s) => s.isActive).length} active',
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            staffAsync.when(
              data: (staffList) {
                if (staffList.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.group_outlined, size: 48, color: theme.colorScheme.outline),
                            const SizedBox(height: 12),
                            const Text('No additional administrators or staff members added yet.'),
                            if (canManageStaff) ...[
                              const SizedBox(height: 16),
                              FilledButton.tonalIcon(
                                onPressed: () => _showStaffDialog(),
                                icon: const Icon(Icons.person_add_rounded),
                                label: const Text('Add Co-Owner / Staff Member'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: staffList.map((staff) {
                    final isAdmin = staff.role == StaffRole.admin || staff.role == StaffRole.owner;
                    final isManager = staff.role == StaffRole.manager;
                    final isViewer = staff.role == StaffRole.viewer;

                    final Color badgeBg = isAdmin
                        ? const Color(0xFFE0E7FF)
                        : isManager
                            ? const Color(0xFFF3E5AB)
                            : isViewer
                                ? const Color(0xFFE0F2FE)
                                : const Color(0xFFF3F4F6);
                    final Color badgeColor = isAdmin
                        ? const Color(0xFF3730A3)
                        : isManager
                            ? const Color(0xFF5D4037)
                            : isViewer
                                ? const Color(0xFF0369A1)
                                : const Color(0xFF4B5563);
                    final String badgeLabel = isAdmin
                        ? 'ADMIN / CO-OWNER'
                        : isManager
                            ? 'MANAGER'
                            : isViewer
                                ? 'AUDITOR / VIEWER'
                                : 'RECEPTIONIST';

                    final chips = [
                      if (staff.canManageSeats) _permChip('Seats'),
                      if (staff.canRecordPayments) _permChip('Billing'),
                      if (staff.canManageStudents) _permChip('Students'),
                      if (staff.canManageRequests) _permChip('Admissions'),
                      if (staff.canManagePlans) _permChip('Plans'),
                      if (staff.canViewRevenue) _permChip('Revenue'),
                      if (staff.canExportData) _permChip('Export'),
                      if (staff.canViewAuditLog) _permChip('Audit Trail'),
                      if (staff.canVoidReceipts) _permChip('Void Receipts'),
                      if (staff.canEditAdmissionDates) _permChip('Edit Dates'),
                    ];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Tier 1: Avatar, Name, Email, Role Badge & Options Menu
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: badgeBg,
                                  radius: 20,
                                  child: Icon(
                                    isAdmin
                                        ? Icons.verified_user_rounded
                                        : isManager
                                            ? Icons.shield_rounded
                                            : Icons.person_rounded,
                                    color: badgeColor,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        staff.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        staff.email,
                                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: badgeBg,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    badgeLabel,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: badgeColor,
                                    ),
                                  ),
                                ),
                                if (isOwner)
                                  PopupMenuButton<String>(
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                                      onSelected: (val) {
                                        if (val == 'edit') {
                                          _showStaffDialog(existingStaff: staff);
                                        } else if (val == 'toggle_active') {
                                          _toggleStaffActive(staff, libraryId);
                                        } else if (val == 'delete') {
                                          _confirmDeleteStaff(staff, libraryId);
                                        }
                                      },
                                      itemBuilder: (ctx) => [
                                        const PopupMenuItem(
                                          value: 'edit',
                                          child: Text('Edit Permissions'),
                                        ),
                                        PopupMenuItem(
                                          value: 'toggle_active',
                                          child: Text(staff.isActive ? 'Pause Access' : 'Activate Access'),
                                        ),
                                        const PopupMenuItem(
                                          value: 'delete',
                                          child: Text('Remove Member', style: TextStyle(color: Colors.red)),
                                        ),
                                      ],
                                  ),
                              ],
                            ),

                            // Tier 2: Full-width Permission Chips
                            if (chips.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              const Divider(height: 1),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: chips,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
              loading: () => const Center(
                child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()),
              ),
              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    ErrorHandler.handleError(err),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    ),
  );
  }

  Widget _permChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black87),
      ),
    );
  }
}
