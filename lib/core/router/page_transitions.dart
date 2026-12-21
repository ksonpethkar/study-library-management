import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/theme/app_motion.dart';

/// Provides smooth page transitions for GoRouter routes.
///
/// Usage: Replace `builder:` with `pageBuilder:` in GoRoute definitions,
/// using one of the static methods below.

class AppPageTransitions {
  /// Standard forward navigation: slide in from right + fade.
  /// Use for detail screens, sub-pages.
  static CustomTransitionPage<void> slideRight({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.pageForward,
      reverseTransitionDuration: AppMotion.pageReverse,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (AppMotion.reduceMotion(context)) return child;
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: AppMotion.standard,
          reverseCurve: AppMotion.exit,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: FadeTransition(
            opacity: Tween<double>(begin: 0.5, end: 1.0).animate(curvedAnimation),
            child: child,
          ),
        );
      },
    );
  }

  /// Vertical slide up: for modal-style screens (forms, wizards, add screens).
  static CustomTransitionPage<void> slideUp({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.modalForward,
      reverseTransitionDuration: AppMotion.modalReverse,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (AppMotion.reduceMotion(context)) return child;
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: AppMotion.standard,
          reverseCurve: AppMotion.exit,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 0.3),
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
            child: child,
          ),
        );
      },
    );
  }

  /// Fade-through: for top-level navigation (auth flow, splash → login → home).
  static CustomTransitionPage<void> fadeThrough({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: AppMotion.fadeThrough,
      reverseTransitionDuration: AppMotion.pageReverse,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        if (AppMotion.reduceMotion(context)) return child;
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: AppMotion.gentle,
          ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: AppMotion.standard),
            ),
            child: child,
          ),
        );
      },
    );
  }

  /// No transition — for shell routes and instant switches.
  static CustomTransitionPage<void> none({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
    );
  }
}
