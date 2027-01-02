import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:study_library/core/config/tenant_config.dart';

/// Centralized, memory-safe brand logo renderer used across headers, drawers,
/// splash/login cards, and empty states.
///
/// - When [logoUrl] is provided, renders it via [CachedNetworkImage] with
///   exact `memCacheWidth`/`memCacheHeight` downsampling.
/// - When [isNeutralTenant] is `true` (Demo or fresh client without a custom
///   logo), displays the clean vector `Icons.local_library_rounded` badge so
///   Client #1's emblem is never leaked.
/// - Otherwise renders the full-bleed espresso-chocolate (`#382820`) Cozy
///   Corner transparent emblem with zero white border.
class BrandLogoWidget extends StatelessWidget {
  final String? logoUrl;
  final double size;
  final BorderRadius? borderRadius;
  final bool isNeutralTenant;
  final Color? fallbackBackground;
  final Color? fallbackIconColor;

  static const Color chocolateBg = Color(0xFF382820);

  const BrandLogoWidget({
    super.key,
    this.logoUrl,
    this.size = 44,
    this.borderRadius,
    this.isNeutralTenant = false,
    this.fallbackBackground,
    this.fallbackIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(size * 0.24);
    final url = logoUrl?.trim() ?? '';
    final cachePx = (size * 2).round().clamp(48, 512);

    if (url.isNotEmpty && (url.startsWith('http://') || url.startsWith('https://'))) {
      return ClipRRect(
        borderRadius: radius,
        child: CachedNetworkImage(
          imageUrl: url,
          width: size,
          height: size,
          memCacheWidth: cachePx,
          memCacheHeight: cachePx,
          fit: BoxFit.cover,
          errorWidget: (_, _, _) => _buildFallback(context, radius),
        ),
      );
    }

    return _buildFallback(context, radius);
  }

  Widget _buildFallback(BuildContext context, BorderRadius radius) {
    if (isNeutralTenant || TenantConfig.cleanWhiteLabel) {
      final primary = Theme.of(context).colorScheme.primary;
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: fallbackBackground ?? primary.withValues(alpha: 0.14),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(
          Icons.local_library_rounded,
          size: size * 0.54,
          color: fallbackIconColor ?? primary,
        ),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fallbackBackground ?? chocolateBg,
        borderRadius: radius,
      ),
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.all(size * 0.08),
      child: Image.asset(
        'assets/images/app_logo_transparent.webp',
        fit: BoxFit.contain,
        cacheWidth: (size * 2).round().clamp(48, 512),
        errorBuilder: (_, _, _) => Icon(
          Icons.local_library_rounded,
          size: size * 0.54,
          color: const Color(0xFFFFF8F0),
        ),
      ),
    );
  }
}
