import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Safe, APK-resilient external link launcher for WhatsApp, Phone Dialer, and Web URLs.
///
/// Prevents unhandled exceptions and silent failures on Android devices where
/// WhatsApp or a handler app may be missing, disabled, or blocked by OEM skins.
class ExternalLinkHelper {
  ExternalLinkHelper._();

  /// Normalizes a phone number for WhatsApp (`wa.me`) URLs.
  static String normalizeWhatsAppNumber(String rawPhone) {
    final digits = rawPhone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';
    if (digits.length == 10) return '91$digits';
    return digits;
  }

  /// Normalizes a phone number for `tel:` links.
  static String normalizeDialNumber(String rawPhone) {
    return rawPhone.replaceAll(RegExp(r'[^0-9+]'), '');
  }

  /// Opens WhatsApp with an optional pre-filled message, with graceful fallbacks.
  static Future<bool> openWhatsApp(
    BuildContext context, {
    required String phone,
    String? message,
    String? fallbackLabel,
  }) async {
    final clean = normalizeWhatsAppNumber(phone);
    if (clean.isEmpty) {
      _showFallbackSnackBar(
        context,
        message: 'WhatsApp number is not available.',
      );
      return false;
    }

    final encodedMsg = (message != null && message.isNotEmpty)
        ? '?text=${Uri.encodeComponent(message)}'
        : '';

    final candidates = <Uri>[
      Uri.parse('https://wa.me/$clean$encodedMsg'),
      Uri.parse('https://api.whatsapp.com/send?phone=$clean${message != null && message.isNotEmpty ? '&text=${Uri.encodeComponent(message)}' : ''}'),
      Uri.parse('whatsapp://send?phone=$clean${message != null && message.isNotEmpty ? '&text=${Uri.encodeComponent(message)}' : ''}'),
    ];

    for (final uri in candidates) {
      try {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        if (launched) return true;
      } catch (_) {
        // Try next candidate URI
      }
    }

    await Clipboard.setData(ClipboardData(text: '+$clean'));
    if (context.mounted) {
      _showFallbackSnackBar(
        context,
        message: fallbackLabel ??
            'Could not open WhatsApp. Number +$clean copied to clipboard.',
        dialPhoneFallback: phone,
      );
    }
    return false;
  }

  /// Opens the device phone dialer for [phone], with clipboard fallback.
  static Future<bool> dialPhone(
    BuildContext context, {
    required String phone,
  }) async {
    final clean = normalizeDialNumber(phone);
    if (clean.isEmpty) {
      _showFallbackSnackBar(
        context,
        message: 'Phone number is not available.',
      );
      return false;
    }

    try {
      final launched = await launchUrl(
        Uri.parse('tel:$clean'),
        mode: LaunchMode.externalApplication,
      );
      if (launched) return true;
    } catch (_) {}

    await Clipboard.setData(ClipboardData(text: clean));
    if (context.mounted) {
      _showFallbackSnackBar(
        context,
        message: 'Could not open dialer. Number $clean copied to clipboard.',
      );
    }
    return false;
  }

  /// Opens a generic external URL safely with clipboard fallback.
  static Future<bool> openUrl(
    BuildContext context,
    String rawUrl, {
    LaunchMode mode = LaunchMode.externalApplication,
    String? errorMessage,
  }) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || !uri.hasScheme) {
      _showFallbackSnackBar(
        context,
        message: errorMessage ?? 'Invalid link.',
      );
      return false;
    }

    try {
      final launched = await launchUrl(uri, mode: mode);
      if (launched) return true;
    } catch (_) {}

    try {
      final fallbackLaunched = await launchUrl(uri, mode: LaunchMode.platformDefault);
      if (fallbackLaunched) return true;
    } catch (_) {}

    await Clipboard.setData(ClipboardData(text: rawUrl));
    if (context.mounted) {
      _showFallbackSnackBar(
        context,
        message: errorMessage ?? 'Could not open link. Copied to clipboard.',
      );
    }
    return false;
  }

  static void _showFallbackSnackBar(
    BuildContext context, {
    required String message,
    String? dialPhoneFallback,
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        action: dialPhoneFallback != null && dialPhoneFallback.trim().isNotEmpty
            ? SnackBarAction(
                label: 'Call',
                onPressed: () {
                  dialPhone(context, phone: dialPhoneFallback);
                },
              )
            : null,
      ),
    );
  }
}
