import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';

class AccountDeletionScreen extends StatefulWidget {
  const AccountDeletionScreen({super.key});

  @override
  State<AccountDeletionScreen> createState() => _AccountDeletionScreenState();
}

class _AccountDeletionScreenState extends State<AccountDeletionScreen> {
  final _controller = TextEditingController();
  bool _agreed = false;

  bool get _canDelete => _agreed && _controller.text == 'DELETE MY ACCOUNT';

  @override
  void dispose() {
    _controller.dispose();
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
        appBar: AppBar(title: Text(AppLocalizations.of(context)?.deleteAccountTitle ?? 'Delete Account')),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, size: 64, color: Colors.red),
              const SizedBox(height: 24),
              Text('Warning', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.red)),
              const SizedBox(height: 16),
              const Text('Deleting your account will permanently erase all your data, including student records, receipts, and settings. This action cannot be undone.'),
              const SizedBox(height: 32),
              const Text('To confirm, please type "DELETE MY ACCOUNT" below:'),
              const SizedBox(height: 8),
              TextField(
                controller: _controller,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'DELETE MY ACCOUNT',
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('I understand this cannot be undone'),
                value: _agreed,
                onChanged: (val) => setState(() => _agreed = val ?? false),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _canDelete
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please contact LibSpace Support to complete permanent account deletion.'),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Delete Account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
