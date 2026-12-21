import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/locale_provider.dart';
import 'package:study_library/l10n/app_localizations.dart';

/// Shows an individual per-user Language Selection bottom sheet (English / हिन्दी / मराठी).
Future<void> showLanguagePickerSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet(
    useRootNavigator: true,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      final currentCode = ref.watch(localeProvider).languageCode;
      final l10n = AppLocalizations.of(ctx);
      final theme = Theme.of(ctx);

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.translate_rounded, color: theme.colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.selectLanguage ?? 'Select App Language',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          l10n?.languageSubtitle ?? 'Choose your personal display language',
                          style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final lang in supportedAppLanguages)
                ListTile(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  selected: currentCode == lang.code,
                  selectedTileColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                  leading: CircleAvatar(
                    radius: 16,
                    backgroundColor: currentCode == lang.code
                        ? theme.colorScheme.primary
                        : theme.colorScheme.surfaceContainerHighest,
                    child: Text(
                      lang.code.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: currentCode == lang.code ? Colors.white : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  title: Text(lang.nativeName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: lang.nativeName != lang.englishName
                      ? Text(lang.englishName, style: const TextStyle(fontSize: 12))
                      : null,
                  trailing: currentCode == lang.code
                      ? Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary)
                      : null,
                  onTap: () async {
                    await ref.read(localeProvider.notifier).setLocale(lang.code);
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}
