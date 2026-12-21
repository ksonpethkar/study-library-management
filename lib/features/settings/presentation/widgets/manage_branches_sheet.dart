import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/saas_providers.dart';
import 'package:study_library/core/services/branch_management_service.dart';
import 'package:study_library/core/widgets/confirm_action_dialog.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/models/library_model.dart';

/// Bottom sheet allowing the library owner to switch, archive, or permanently
/// delete secondary study-centre branches.
class ManageBranchesSheet extends ConsumerStatefulWidget {
  const ManageBranchesSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => const ManageBranchesSheet(),
    );
  }

  @override
  ConsumerState<ManageBranchesSheet> createState() => _ManageBranchesSheetState();
}

class _ManageBranchesSheetState extends ConsumerState<ManageBranchesSheet> {
  String? _busyBranchId;

  Future<void> _archiveBranch(LibraryModel branch, List<LibraryModel> allBranches) async {
    final ok = await ConfirmActionDialog.show(
      context,
      title: 'Archive "${branch.name}"?',
      message:
          'This hides the branch from your Branch switcher and frees up your branch quota while keeping student and receipt records safe.',
      beforeLabel: 'ACTIVE',
      afterLabel: 'ARCHIVED',
      confirmLabel: 'Archive Branch',
    );
    if (!ok || !mounted) return;

    setState(() => _busyBranchId = branch.id);
    try {
      await BranchManagementService.archiveBranch(branch.id);
      if (!mounted) return;
      _switchToFallbackIfNeeded(branch.id, allBranches);
      ref.invalidate(ownedBranchesProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Archived "${branch.name}"'),
          backgroundColor: const Color(0xFF059669),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to archive branch: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _busyBranchId = null);
    }
  }

  Future<void> _deleteBranch(LibraryModel branch, List<LibraryModel> allBranches) async {
    final ok = await TypedConfirmDialog.show(
      context,
      title: 'Delete "${branch.name}" Permanently?',
      message:
          'This will permanently erase "${branch.name}" along with all its desks, students, plans, and payment receipts. This cannot be undone.',
      keyword: 'DELETE',
      confirmLabel: 'Delete Permanently',
    );
    if (!ok || !mounted) return;

    setState(() => _busyBranchId = branch.id);
    try {
      await BranchManagementService.deleteLibraryCompletely(branch.id);
      if (!mounted) return;
      _switchToFallbackIfNeeded(branch.id, allBranches);
      ref.invalidate(ownedBranchesProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted "${branch.name}" permanently'),
          backgroundColor: const Color(0xFF059669),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete branch: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _busyBranchId = null);
    }
  }

  void _switchToFallbackIfNeeded(String removedId, List<LibraryModel> allBranches) {
    if (ref.read(currentLibraryIdProvider) != removedId) return;
    final remaining = allBranches.where((b) => b.id != removedId).toList();
    final fallbackId = remaining.isNotEmpty
        ? remaining.first.id
        : CurrentLibraryNotifier.defaultLibraryId;
    ref.read(currentLibraryIdProvider.notifier).set(fallbackId);
  }

  @override
  Widget build(BuildContext context) {
    final branchesAsync = ref.watch(ownedBranchesProvider);
    final activeId = ref.watch(currentLibraryIdProvider);

    return Center(
      heightFactor: 1.0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540, maxHeight: 620),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            14,
            20,
            20 + MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const SizedBox(height: 14),
              const Text(
                'Manage Branches',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Switch between branches, archive unused ones, or permanently remove test branches.',
                style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 14),
              Flexible(
                child: branchesAsync.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('Could not load branches: $e')),
                  data: (branches) {
                    if (branches.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('No branches found for this account.'),
                        ),
                      );
                    }
                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: branches.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final b = branches[index];
                        final isCurrent = b.id == activeId;
                        final isPrimary = b.id == CurrentLibraryNotifier.defaultLibraryId ||
                            branches.length <= 1;
                        final isBusy = _busyBranchId == b.id;

                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isCurrent
                                  ? const Color(0xFF0D9488)
                                  : Colors.grey.withValues(alpha: 0.25),
                              width: isCurrent ? 1.5 : 1,
                            ),
                            color: isCurrent
                                ? const Color(0xFF0D9488).withValues(alpha: 0.06)
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.storefront_rounded,
                                      size: 20, color: Color(0xFF0D9488)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      b.name.isNotEmpty ? b.name : b.id,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (isCurrent)
                                    _badge('ACTIVE', const Color(0xFF0D9488)),
                                  if (isPrimary) ...[
                                    const SizedBox(width: 6),
                                    _badge('PRIMARY', const Color(0xFF475569)),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'ID: ${b.id}${b.joinCode.isNotEmpty ? ' • Join Code: ${b.joinCode}' : ''}',
                                style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  if (!isCurrent)
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: isBusy
                                            ? null
                                            : () {
                                                ref
                                                    .read(currentLibraryIdProvider.notifier)
                                                    .set(b.id);
                                                Navigator.pop(context);
                                              },
                                        icon: const Icon(Icons.swap_horiz_rounded, size: 16),
                                        label: const Text('Switch'),
                                      ),
                                    ),
                                  if (!isCurrent && !isPrimary) const SizedBox(width: 8),
                                  if (!isPrimary) ...[
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: isBusy
                                            ? null
                                            : () => _archiveBranch(b, branches),
                                        icon: const Icon(Icons.archive_outlined, size: 16),
                                        label: const Text('Archive'),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: FilledButton.icon(
                                        style: FilledButton.styleFrom(
                                          backgroundColor: Colors.red.shade600,
                                        ),
                                        onPressed: isBusy
                                            ? null
                                            : () => _deleteBranch(b, branches),
                                        icon: isBusy
                                            ? const SizedBox(
                                                width: 14,
                                                height: 14,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: Colors.white,
                                                ),
                                              )
                                            : const Icon(Icons.delete_outline_rounded, size: 16),
                                        label: const Text('Delete'),
                                      ),
                                    ),
                                  ],
                                  if (isPrimary && isCurrent)
                                    Expanded(
                                      child: Text(
                                        'Primary branch is protected and cannot be removed.',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}
