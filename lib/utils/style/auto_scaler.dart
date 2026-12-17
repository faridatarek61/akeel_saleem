// lib/utils/auto_scaler.dart
//
// Usage — wrap your app once:
//   void main() => runApp(AutoScaler(child: MyApp()));
//
// That's it. No .sp() needed anywhere.
// Text, icons, and spacing scale automatically via MediaQuery + Theme override.

import 'package:flutter/material.dart';

class AutoScalerConfig {
  /// Screen size your UI was designed for
  final double designWidth;
  final double designHeight;

  final double minScale;
  final double maxScale;

  const AutoScalerConfig({
    this.designWidth  = 430,
    this.designHeight = 932,
    this.minScale     = 0.75,
    this.maxScale     = 1.4,
  });
}

class AutoScaler extends StatelessWidget {
  final Widget child;
  final AutoScalerConfig config;

  const AutoScaler({
    super.key,
    required this.child,
    this.config = const AutoScalerConfig(),
  });

  double _scale(double screenW) =>
      (screenW / config.designWidth).clamp(config.minScale, config.maxScale);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final scale = _scale(constraints.maxWidth);

        // ── 1. Override MediaQuery ──────────────────────────────────────
        // textScaler → scales ALL Text widgets automatically (no .sp needed)
        final mq = MediaQuery.of(ctx);
        final newMq = mq.copyWith(
          textScaler: TextScaler.linear(scale),
        );

        // ── 2. Override Theme ───────────────────────────────────────────
        // iconTheme  → scales ALL Icon widgets automatically
        // textTheme  → scales theme-based text styles (AppBar, Buttons…)
        final base = Theme.of(ctx);
        final newTheme = base.copyWith(
          iconTheme: base.iconTheme.copyWith(
            size: (base.iconTheme.size ?? 24) * scale,
          ),
          textTheme: base.textTheme.apply(fontSizeFactor: scale),
          primaryTextTheme: base.primaryTextTheme.apply(fontSizeFactor: scale),
          appBarTheme: base.appBarTheme.copyWith(
            iconTheme: base.appBarTheme.iconTheme?.copyWith(
              size: (base.appBarTheme.iconTheme?.size ?? 24) * scale,
            ),
            titleTextStyle: base.appBarTheme.titleTextStyle?.copyWith(
              fontSize: (base.appBarTheme.titleTextStyle?.fontSize ?? 20) * scale,
            ),
          ),
        );

        return _AutoScalerScope(
          scale: scale,
          child: MediaQuery(
            data: newMq,
            child: Theme(
              data: newTheme,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// Opt-out — restore original MediaQuery + Theme
// ─────────────────────────────────────────────

/// Use this to disable scaling for a specific subtree.
/// Example: NoScale(child: MyDialog())
class NoScale extends StatelessWidget {
  final Widget child;
  const NoScale({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final scope = _AutoScalerScope.maybeOf(context);
    if (scope == null) return child;

    final scale = scope.scale;

    // Undo textScaler
    final mq = MediaQuery.of(context);
    final restoredMq = mq.copyWith(
      textScaler: TextScaler.linear(mq.textScaler.scale(1) / scale),
    );

    // Undo icon + text scaling from theme
    final theme = Theme.of(context);
    final restoredTheme = theme.copyWith(
      iconTheme: theme.iconTheme.copyWith(
        size: (theme.iconTheme.size ?? 24) / scale,
      ),
      textTheme: theme.textTheme.apply(fontSizeFactor: 1 / scale),
      primaryTextTheme: theme.primaryTextTheme.apply(fontSizeFactor: 1 / scale),
    );

    return _AutoScalerScope(
      scale: 1.0,
      child: MediaQuery(
        data: restoredMq,
        child: Theme(
          data: restoredTheme,
          child: child,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Internal scope
// ─────────────────────────────────────────────

class _AutoScalerScope extends InheritedWidget {
  final double scale;

  const _AutoScalerScope({
    required this.scale,
    required super.child,
  });

  static _AutoScalerScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AutoScalerScope>();

  @override
  bool updateShouldNotify(_AutoScalerScope old) => old.scale != scale;
}

// ─────────────────────────────────────────────
// Public — read scale manually if ever needed
// ─────────────────────────────────────────────

/// AutoScalerScope.of(context) → current scale factor
class AutoScalerScope {
  AutoScalerScope._();
  static double of(BuildContext context) =>
      _AutoScalerScope.maybeOf(context)?.scale ?? 1.0;
}