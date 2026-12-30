import 'package:flutter/material.dart';

/// Reusable Material 3 screen scaffold featuring:
/// 1. A pinned collapsing [SliverAppBar] so headings render clearly across the
///    full screen width when opened (never squeezed by side action icons) and
///    smoothly collapse into a compact bar as the user scrolls down.
/// 2. An optional sticky [bottomActionBar] (e.g. Save / Submit CTA) anchored
///    cleanly above system navigation bars so primary actions stay reachable
///    without crowding the top header.
class CollapsibleHeaderScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;
  final List<Widget> slivers;
  final PreferredSizeWidget? bottom;
  final Widget? tabBody;
  final Widget? bottomActionBar;
  final double expandedHeight;
  final Color? backgroundColor;
  final bool centerTitle;

  const CollapsibleHeaderScaffold({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.actions,
    this.slivers = const [],
    this.bottom,
    this.tabBody,
    this.bottomActionBar,
    this.expandedHeight = 104,
    this.backgroundColor,
    this.centerTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final hasSubtitle = subtitle != null && subtitle!.trim().isNotEmpty;
    final resolvedExpanded = hasSubtitle ? expandedHeight + 18 : expandedHeight;
    final bottomHeight = bottom?.preferredSize.height ?? 0.0;

    final appBar = SliverAppBar(
      pinned: true,
      expandedHeight: resolvedExpanded + bottomHeight,
      centerTitle: centerTitle,
      leading: leading,
      actions: actions,
      bottom: bottom,
      backgroundColor: backgroundColor ?? theme.colorScheme.surface,
      surfaceTintColor: theme.colorScheme.surfaceTint,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final topPadding = MediaQuery.of(context).padding.top;
          final collapsedHeight = kToolbarHeight + topPadding + bottomHeight;
          final currentHeight = constraints.biggest.height;
          final span = (resolvedExpanded + bottomHeight + topPadding - collapsedHeight)
              .clamp(1.0, double.infinity);
          final t = ((currentHeight - collapsedHeight) / span).clamp(0.0, 1.0);
          final isCollapsed = t < 0.35;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Collapsed single-line title tucked between leading & actions
              if (isCollapsed)
                Positioned(
                  left: leading != null ? 56 : 16,
                  right: (actions != null && actions!.isNotEmpty)
                      ? (actions!.length * 48.0).clamp(48.0, 144.0)
                      : 16,
                  bottom: bottomHeight,
                  height: kToolbarHeight,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              // Expanded full-width title below the toolbar row
              Positioned(
                left: 16,
                right: 16,
                bottom: bottomHeight + 12,
                child: Opacity(
                  opacity: t.clamp(0.0, 1.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          height: 1.15,
                          fontSize: 22,
                        ),
                      ),
                      if (hasSubtitle) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      body: tabBody != null
          ? NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [appBar],
              body: tabBody!,
            )
          : CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                appBar,
                ...slivers,
              ],
            ),
      bottomNavigationBar: bottomActionBar == null
          ? null
          : Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: theme.dividerColor.withValues(alpha: isDark ? 0.35 : 0.25),
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  child: bottomActionBar!,
                ),
              ),
            ),
    );
  }
}
