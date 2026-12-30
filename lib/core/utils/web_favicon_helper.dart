import 'package:flutter/foundation.dart';
import 'web_favicon_stub.dart'
    if (dart.library.js_interop) 'web_favicon_web.dart';

/// Generates a clean SVG data URI circle tinted with the client's exact
/// [accentColor] (matching `public/index.html`'s `buildNeutralCircleSvg`)
/// whenever the organisation has not uploaded a custom logo image.
String buildNeutralThemeLogoSvg(int accentColor) {
  final hex = '#${(accentColor & 0x00FFFFFF).toRadixString(16).padLeft(6, '0')}';
  final svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">'
      '<circle cx="32" cy="32" r="32" fill="$hex" fill-opacity="0.16"/>'
      '<g transform="translate(14,14) scale(1.5)" fill="$hex">'
      '<circle cx="12" cy="5" r="3"/>'
      '<path d="M12 11.55c-2.36-2.19-5.5-3.55-8.98-3.55-.55 0-1 .45-1 1v9.5c0 .55.45 1 1 1 3.16 0 6.13 1.08 8.53 2.94.26.2.64.2.9 0 2.4-1.86 5.37-2.94 8.53-2.94.55 0 1-.45 1-1V9c0-.55-.45-1-1-1-3.48 0-6.62 1.36-8.98 3.55z"/>'
      '</g></svg>';
  return 'data:image/svg+xml,${Uri.encodeComponent(svg)}';
}

void setWebTabBranding({String? logoUrl, String? title, int? accentColor}) {
  if (!kIsWeb) return;
  final trimmed = (logoUrl ?? '').trim();
  final resolvedLogo = trimmed.isNotEmpty
      ? trimmed
      : (accentColor != null && accentColor != 0
          ? buildNeutralThemeLogoSvg(accentColor)
          : '');
  WebFaviconPlatform.updateBranding(logoUrl: resolvedLogo, title: title);
}
